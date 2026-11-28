//! **I/Q BUFFER**: the receiver's own signal kept on disk, and played back.
//!
//! Two halves on screen. The settings page of a receiver (Audio) turns its
//! buffer on, picks the folder — and says plainly when that folder is not on a
//! hard disk, because a buffer written around the clock wears flash out — the
//! retention (12 to 96 hours) and whether every sample is kept or only what
//! the squelch let through. A radio tab whose interface is "I/Q buffer
//! playback" then shows the strip below in place of the ordinary playback bar:
//! a timeline of the whole buffer with every transmission marked, and the
//! steps an operator uses to go back — ten seconds, a minute, the previous or
//! the next transmission, or straight back to live.

use std::cell::RefCell;
use std::path::PathBuf;
use std::time::{Duration, Instant};

use crate::i18n::tr;
use eframe::egui::{self, RichText};
use sdroxide_types::{Command, PlaybackCommand, PlaybackStatus, TimeShiftConfig, TimeShiftMode};

use super::SdroxideApp;

/// One closed transmission from the buffer's list (`transmissions.tsv`).
#[derive(Debug, Clone, PartialEq)]
pub(in crate::app) struct Mark {
    pub start_s: f64,
    pub end_s: f64,
    pub dial_hz: f64,
    pub name: String,
    /// Digital with no speech heard in it (the fifth column says "data").
    pub data: bool,
    /// Analog with no voice heard in it (the fifth column says "quiet").
    pub quiet: bool,
}

/// The lines of `transmissions.tsv`: start and end in Unix ms, the dial in Hz,
/// the memory channel's name.
pub(in crate::app) fn parse_marks(text: &str) -> Vec<Mark> {
    text.lines()
        .filter_map(|l| {
            let mut it = l.splitn(5, '\t');
            let start: i64 = it.next()?.parse().ok()?;
            let end: i64 = it.next()?.parse().ok()?;
            let dial: f64 = it.next()?.parse().ok()?;
            let name = it.next().unwrap_or("").trim().to_string();
            let kind = it.next().unwrap_or("").trim();
            Some(Mark {
                start_s: start as f64 / 1000.0,
                end_s: end as f64 / 1000.0,
                dial_hz: dial,
                name,
                data: kind == "data",
                quiet: kind == "quiet",
            })
        })
        .collect()
}

/// The transmission to go to from `at` (Unix seconds): the next one starting
/// after it, or — going back — the one before, unless `at` is more than a
/// second and a half into one, which then goes back to its own start, the way
/// a player's "previous" does.
pub(in crate::app) fn neighbour(marks: &[Mark], at: f64, forward: bool) -> Option<&Mark> {
    if forward {
        marks.iter().find(|m| m.start_s > at + 0.5)
    } else {
        marks.iter().rev().find(|m| m.start_s < at - 1.5)
    }
}

/// How far past a transmission's end the playback goes before moving on to the next one: the
/// tail of the last word, and a moment of quiet to tell the two apart.
pub(in crate::app) const ADVANCE_TAIL_S: f64 = 0.8;
/// Past this much more, the position was moved by hand (a step, the timeline), not played out.
const ADVANCE_WINDOW_S: f64 = 5.0;

/// What to do once the transmission `was` (start, end; Unix seconds) has been playing and the
/// position is now `at`.
#[derive(Debug, PartialEq)]
pub(in crate::app) enum AfterPlayed<'a> {
    /// Still in it, or not yet past its tail.
    Wait,
    /// Played out: go to this one, the next newer in the list.
    Go(&'a Mark),
    /// Played out with nothing newer in the list (it plays on, as before), or the position
    /// was moved away by hand: stop following.
    Forget,
}

/// SP9TKN, 2026-11-28: "po zakonczonym odtwarzaniu nagrania odtwarzaj kolejne" - one
/// transmission, then the next newer one in the list, gaps and hidden ones skipped.
pub(in crate::app) fn after_played(marks: &[Mark], was: (f64, f64), at: f64) -> AfterPlayed<'_> {
    if at < was.0 || at > was.1 + ADVANCE_TAIL_S + ADVANCE_WINDOW_S {
        return AfterPlayed::Forget;
    }
    if at < was.1 + ADVANCE_TAIL_S {
        return AfterPlayed::Wait;
    }
    match marks.iter().find(|m| m.start_s > was.0 + 0.01) {
        Some(m) => AfterPlayed::Go(m),
        None => AfterPlayed::Forget,
    }
}

/// The screen's own state: the list read from disk, what the folder is on.
#[derive(Default)]
pub(in crate::app) struct TimeShiftUi {
    marks: Vec<Mark>,
    marks_read: Option<Instant>,
    /// The timeline position under the pointer while it is being dragged.
    scrub: Option<f64>,
    show_list: bool,
    /// How much of the buffer the timeline shows, in seconds around the
    /// playing position; 0 is all of it.
    zoom: f64,
    /// The timeline's window, held still while it is pressed or dragged —
    /// centred on the playing position it would move under the pointer.
    drag_window: Option<(f64, f64)>,
    /// A time (Unix seconds) clicked on the timeline, and when: the list keeps
    /// scrolling to it for a moment, while the seek lands and the window follows.
    scroll_to: Option<(f64, Instant)>,
    /// The transmission framed in the list last frame (its start): where the
    /// timeline's line is.
    framed: Option<f64>,
    /// The list's scroll offset and height as last drawn, to tell whether the
    /// framed row is in sight.
    list_view: Option<(f32, f32)>,
    /// What the settings page last learnt about the chosen folder's drive,
    /// and when — asked again every few seconds, not every frame.
    #[cfg(not(target_arch = "wasm32"))]
    drive: RefCell<Option<(PathBuf, Instant, sdroxide_config::disk::DriveInfo)>>,
    /// Settings changed on the page, waiting for `&mut self` to be sent.
    pub(in crate::app) pending: RefCell<Option<TimeShiftConfig>>,
    /// The hold last asked of this tab's playback (see `set_timeshift_hold`).
    hold_sent: Option<bool>,
    /// The listed transmission the playback is in or has just played (start, end), followed
    /// so the next newer one plays after it (`after_played`).
    playing: Option<(f64, f64)>,
    /// A move on to the next transmission sent, and when: not repeated while the seek lands.
    advanced: Option<Instant>,
}

/// `12.3 GB`, `640 MB`.
fn size(bytes: f64) -> String {
    if bytes >= 1e9 { format!("{:.1} GB", bytes / 1e9) } else { format!("{:.0} MB", bytes / 1e6) }
}

/// `1 h 12 min`, `4 min 05 s`.
fn span_text(secs: f64) -> String {
    let s = secs.max(0.0) as i64;
    if s >= 3600 {
        format!("{} h {:02} min", s / 3600, s % 3600 / 60)
    } else {
        format!("{} min {:02} s", s / 60, s % 60)
    }
}

/// The part of the buffer the timeline shows, as positions in it (seconds
/// after its oldest sample): all of it, or `zoom` seconds around `pos`, kept
/// inside the buffer.
fn window(total: f64, pos: f64, zoom: f64) -> (f64, f64) {
    let total = total.max(0.0);
    if zoom <= 0.0 || zoom >= total {
        return (0.0, total);
    }
    let w1 = (pos + zoom / 2.0).min(total);
    let w0 = (w1 - zoom).max(0.0);
    (w0, w0 + zoom)
}

/// A channel's own colour, the same one the scanner page gives it: a hue from
/// its name, at HSL saturation 85 % and lightness 55 %.
fn channel_colour(name: &str) -> egui::Color32 {
    let name = if name.is_empty() { "?" } else { name };
    let h = name.chars().fold(0u32, |h, c| (h * 31 + c as u32) % 360) as f32;
    let (s, l) = (0.85f32, 0.55f32);
    let c = (1.0 - (2.0 * l - 1.0).abs()) * s;
    let x = c * (1.0 - ((h / 60.0) % 2.0 - 1.0).abs());
    let (r, g, b) = match (h / 60.0) as u32 {
        0 => (c, x, 0.0),
        1 => (x, c, 0.0),
        2 => (0.0, c, x),
        3 => (0.0, x, c),
        4 => (x, 0.0, c),
        _ => (c, 0.0, x),
    };
    let m = l - c / 2.0;
    let u = |v: f32| ((v + m) * 255.0).round().clamp(0.0, 255.0) as u8;
    egui::Color32::from_rgb(u(r), u(g), u(b))
}

/// A Unix time as the station's local clock reads it.
fn local(unix: f64, with_date: bool) -> String {
    use chrono::TimeZone;
    let secs = unix.floor() as i64;
    match chrono::Local.timestamp_opt(secs, 0).single() {
        Some(t) if with_date => t.format("%d.%m %H:%M:%S").to_string(),
        Some(t) => t.format("%H:%M:%S").to_string(),
        None => String::from("—"),
    }
}

impl SdroxideApp {
    /// Hold this tab's buffer playback while it is not on show, so it costs
    /// nothing until it is looked at again, and carries on from the same place
    /// then. Sent only on a change; a no-op on every other kind of radio.
    pub(crate) fn set_timeshift_hold(&mut self, hold: bool) {
        if !self.plays_timeshift() || self.timeshift_ui.hold_sent == Some(hold) {
            return;
        }
        self.timeshift_ui.hold_sent = Some(hold);
        self.ctrl.send(Command::Playback(PlaybackCommand::Hold(hold)));
    }

    /// Whether this tab plays an I/Q buffer back.
    pub(in crate::app) fn plays_timeshift(&self) -> bool {
        self.radio_cfg.as_ref().is_some_and(|c| c.backend == sdroxide_types::Backend::TimeShift)
    }

    /// Read the played radio's list of transmissions again, every few seconds.
    #[cfg(not(target_arch = "wasm32"))]
    fn refresh_marks(&mut self) {
        if self.timeshift_ui.marks_read.is_some_and(|t| t.elapsed() < Duration::from_secs(5)) {
            return;
        }
        self.timeshift_ui.marks_read = Some(Instant::now());
        let Some(from) = self.radio_cfg.as_ref().map(|c| c.timeshift_play.source_radio) else { return };
        let cfg = sdroxide_config::Store::radio(from).load_timeshift_config();
        let dir = sdroxide_config::timeshift_radio_dir(&cfg, from);
        let text = std::fs::read_to_string(dir.join("transmissions.tsv")).unwrap_or_default();
        let mut marks = parse_marks(&text);
        // Left off the list, the timeline and the steps, as the receiver's settings say.
        if cfg.hide_voiceless || cfg.hide_quiet {
            marks.retain(|m| !(cfg.hide_voiceless && m.data) && !(cfg.hide_quiet && m.quiet));
        }
        self.timeshift_ui.marks = marks;
    }

    #[cfg(target_arch = "wasm32")]
    fn refresh_marks(&mut self) {}

    /// Send any settings the page changed. Called once the settings window
    /// has given `&mut self` back.
    pub(in crate::app) fn flush_timeshift_settings(&mut self) {
        if let Some(cfg) = self.timeshift_ui.pending.get_mut().take() {
            self.ctrl.send(Command::SetTimeShift(cfg));
        }
    }

    /// The playback strip of an I/Q buffer: where in the buffer, how far behind
    /// live, the steps back and forth, and the timeline with the transmissions.
    pub(in crate::app) fn timeshift_strip(
        &mut self,
        ui: &mut egui::Ui,
        st: &PlaybackStatus,
        cmds: &mut Vec<Command>,
    ) {
        self.refresh_marks();
        let oldest = st.stamp.map_or(0, |s| s.unix) as f64;
        let total = st.duration_s.unwrap_or(0.0).max(0.0);
        let pos = self.timeshift_ui.scrub.unwrap_or(st.position_s).clamp(0.0, total.max(0.0));
        let at = oldest + pos;
        let behind = (total - pos).max(0.0);
        let seek = |cmds: &mut Vec<Command>, to: f64| {
            cmds.push(Command::Playback(PlaybackCommand::Seek(to.clamp(0.0, total))));
        };
        let win = self
            .timeshift_ui
            .drag_window
            .unwrap_or_else(|| window(total, st.position_s.clamp(0.0, total), self.timeshift_ui.zoom));
        self.follow_transmissions(oldest, total, at, st.paused, cmds);

        ui.horizontal_wrapped(|ui| {
            ui.label(RichText::new(tr!("timeshift-strip-label")).strong().color(crate::theme::ALERT()));
            ui.label(RichText::new(local(at, true)).monospace().size(13.0).strong());
            let lag = if behind < 4.0 {
                tr!("timeshift-at-live")
            } else {
                tr!("timeshift-behind-live", span = span_text(behind))
            };
            ui.label(RichText::new(lag).size(11.0).color(crate::theme::gray(170)));
            if let Some(stamp) = st.stamp {
                ui.label(
                    RichText::new(format!(
                        "{:.4} MHz{}",
                        stamp.freq_hz / 1e6,
                        stamp.mode.map(|m| format!(" {}", m.label())).unwrap_or_default()
                    ))
                    .monospace()
                    .size(11.0)
                    .color(crate::theme::CYAN_DIM()),
                );
            }
            ui.label(RichText::new(&st.name).size(10.5).color(crate::theme::gray(140)));
        });

        ui.horizontal_wrapped(|ui| {
            let prev = neighbour(&self.timeshift_ui.marks, at, false).map(|m| m.start_s);
            let next = neighbour(&self.timeshift_ui.marks, at, true).map(|m| m.start_s);
            if crate::chrome::chip_enabled(ui, prev.is_some(), false, &tr!("timeshift-prev"))
                .on_hover_text(tr!("timeshift-prev-hint"))
                .clicked()
                && let Some(t) = prev
            {
                seek(cmds, t - oldest - 0.5);
            }
            for (label, step) in [("−1 min", -60.0), ("−10 s", -10.0)] {
                if crate::chrome::chip(ui, false, label).clicked() {
                    seek(cmds, pos + step);
                }
            }
            let (label, hover) = if st.paused {
                (tr!("playback-play"), tr!("playback-carry-on"))
            } else {
                (tr!("playback-pause"), tr!("playback-pause-hint"))
            };
            if crate::chrome::chip(ui, false, label).on_hover_text(hover).clicked() {
                cmds.push(Command::Playback(PlaybackCommand::Pause(!st.paused)));
            }
            for (label, step) in [("+10 s", 10.0), ("+1 min", 60.0)] {
                if crate::chrome::chip(ui, false, label).clicked() {
                    seek(cmds, pos + step);
                }
            }
            if crate::chrome::chip_enabled(ui, next.is_some(), false, &tr!("timeshift-next"))
                .on_hover_text(tr!("timeshift-next-hint"))
                .clicked()
                && let Some(t) = next
            {
                seek(cmds, t - oldest - 0.5);
            }
            if crate::chrome::chip_accent(
                ui,
                behind < 4.0,
                tr!("timeshift-live"),
                crate::theme::ALERT(),
                egui::Color32::WHITE,
            )
            .on_hover_text(tr!("timeshift-live-hint"))
            .clicked()
            {
                seek(cmds, total - 3.0);
                if st.paused {
                    cmds.push(Command::Playback(PlaybackCommand::Pause(false)));
                }
            }
            let (a, b) = (oldest + win.0, oldest + win.1);
            let n = self.timeshift_ui.marks.iter().filter(|m| m.end_s >= a && m.start_s <= b).count();
            if crate::chrome::chip(ui, self.timeshift_ui.show_list, tr!("timeshift-list", n = n)).clicked() {
                self.timeshift_ui.show_list = !self.timeshift_ui.show_list;
            }
            ui.add_space(6.0);
            let all = tr!("timeshift-zoom-all");
            for (label, zoom) in [(all.as_str(), 0.0), ("1 h", 3600.0), ("10 min", 600.0), ("2 min", 120.0)] {
                if crate::chrome::chip(ui, self.timeshift_ui.zoom == zoom, label)
                    .on_hover_text(tr!("timeshift-zoom-hint"))
                    .clicked()
                {
                    self.timeshift_ui.zoom = zoom;
                }
            }
        });

        self.timeshift_timeline(ui, oldest, total, pos, win, cmds);

        if self.timeshift_ui.show_list {
            self.timeshift_list(ui, oldest, total, at, win, cmds);
        }
        if let Some(f) = &st.fault {
            ui.label(RichText::new(f).size(10.5).color(crate::theme::ALERT()));
        }
    }

    /// One transmission played, then the next newer in the list (SP9TKN, 2026-11-28).
    fn follow_transmissions(&mut self, oldest: f64, total: f64, at: f64, paused: bool, cmds: &mut Vec<Command>) {
        let ts = &mut self.timeshift_ui;
        if ts.advanced.is_some_and(|t| t.elapsed() < Duration::from_millis(2000)) {
            return; // the last move is still landing
        }
        ts.advanced = None;
        if let Some(m) = ts.marks.iter().find(|m| at >= m.start_s && at <= m.end_s) {
            ts.playing = Some((m.start_s, m.end_s));
            return;
        }
        let Some(was) = ts.playing else { return };
        if paused || ts.scrub.is_some() || ts.drag_window.is_some() {
            return;
        }
        match after_played(&ts.marks, was, at) {
            AfterPlayed::Wait => {}
            AfterPlayed::Forget => ts.playing = None,
            AfterPlayed::Go(next) => {
                let start = next.start_s;
                cmds.push(Command::Playback(PlaybackCommand::Seek((start - oldest - 0.5).clamp(0.0, total))));
                ts.playing = None;
                ts.advanced = Some(Instant::now());
                ts.scroll_to = Some((start, Instant::now()));
            }
        }
    }

    /// The buffer as a bar — all of it, or the window around the playing
    /// position: transmissions in their channel's colour, the playback position
    /// as a line. Click or drag to go anywhere; the list then shows that time.
    fn timeshift_timeline(
        &mut self,
        ui: &mut egui::Ui,
        oldest: f64,
        total: f64,
        pos: f64,
        win: (f64, f64),
        cmds: &mut Vec<Command>,
    ) {
        let w = ui.available_width().max(120.0);
        let (rect, resp) = ui.allocate_exact_size(egui::vec2(w, 26.0), egui::Sense::click_and_drag());
        let painter = ui.painter_at(rect);
        painter.rect_filled(rect, 3.0, crate::theme::INPUT_BG());
        painter.rect_stroke(rect, 3.0, egui::Stroke::new(1.0, crate::theme::LINE()), egui::StrokeKind::Inside);
        if total <= 0.0 {
            return;
        }
        let (w0, w1) = win;
        let span = (w1 - w0).max(1e-3);
        let x_of = |t: f64| rect.left() + (((t - w0) / span).clamp(0.0, 1.0) as f32) * rect.width();
        let band = egui::Rangef::new(rect.top() + 5.0, rect.bottom() - 5.0);
        let font = egui::FontId::proportional(9.5);
        for m in &self.timeshift_ui.marks {
            let (a, b) = (m.start_s - oldest, m.end_s - oldest);
            if b < w0 || a > w1 {
                continue;
            }
            let (x0, x1) = (x_of(a), x_of(b).max(x_of(a) + 1.0));
            let r = egui::Rect::from_x_y_ranges(egui::Rangef::new(x0, x1), band);
            painter.rect_filled(r, 0.0, channel_colour(&m.name));
            if x1 - x0 > 60.0 && !m.name.is_empty() {
                painter.with_clip_rect(r.intersect(rect)).text(
                    egui::pos2(x0 + 3.0, r.center().y),
                    egui::Align2::LEFT_CENTER,
                    &m.name,
                    font.clone(),
                    egui::Color32::BLACK,
                );
            }
        }
        // Ticks every minute, ten minutes, hour or six hours, whichever gives a
        // handful, so the bar reads as a clock.
        let step = [60.0, 600.0, 3600.0, 21600.0].into_iter().find(|s| span / s <= 12.0).unwrap_or(21600.0);
        let mut tick = ((oldest + w0) / step).ceil() * step;
        while tick < oldest + w1 {
            let x = x_of(tick - oldest);
            painter.line_segment(
                [egui::pos2(x, rect.bottom() - 4.0), egui::pos2(x, rect.bottom())],
                egui::Stroke::new(1.0, crate::theme::gray(120)),
            );
            tick += step;
        }
        if pos >= w0 && pos <= w1 {
            let x = x_of(pos);
            painter.line_segment(
                [egui::pos2(x, rect.top()), egui::pos2(x, rect.bottom())],
                egui::Stroke::new(2.0, crate::theme::ALERT()),
            );
        }
        let to_pos = |p: egui::Pos2| w0 + (((p.x - rect.left()) / rect.width()).clamp(0.0, 1.0) as f64) * span;
        if let Some(p) = resp.hover_pos() {
            let t = to_pos(p);
            let slack = span * 0.004;
            let near = self
                .timeshift_ui
                .marks
                .iter()
                .find(|m| m.start_s - oldest <= t + slack && m.end_s - oldest >= t - slack);
            let mut text = local(oldest + t, true);
            if let Some(m) = near {
                text.push_str(&format!(
                    "\n{}  ·  {}  ·  {:.4} MHz  ·  {}",
                    local(m.start_s, false),
                    span_text(m.end_s - m.start_s),
                    m.dial_hz / 1e6,
                    m.name
                ));
            }
            resp.clone().on_hover_text_at_pointer(text);
        }
        if resp.dragged()
            && let Some(p) = resp.interact_pointer_pos()
        {
            self.timeshift_ui.scrub = Some(to_pos(p));
        }
        if resp.drag_stopped() || resp.clicked() {
            let to = resp.interact_pointer_pos().map(to_pos).or(self.timeshift_ui.scrub);
            if let Some(to) = to {
                cmds.push(Command::Playback(PlaybackCommand::Seek(to)));
                // The list follows: shown, scrolled to that time.
                self.timeshift_ui.show_list = true;
                self.timeshift_ui.scroll_to = Some((oldest + to, Instant::now()));
            }
            self.timeshift_ui.scrub = None;
            self.timeshift_ui.drag_window = None;
        } else if resp.is_pointer_button_down_on() || resp.dragged() {
            self.timeshift_ui.drag_window.get_or_insert(win);
        } else {
            self.timeshift_ui.drag_window = None;
        }
        // The window's two ends.
        let small = |s: String| RichText::new(s).size(10.0).color(crate::theme::gray(140));
        ui.horizontal(|ui| {
            ui.label(small(local(oldest + w0, span > 3600.0)));
            ui.with_layout(egui::Layout::right_to_left(egui::Align::Center), |ui| {
                let right = if w1 >= total - 2.0 { tr!("timeshift-at-live") } else { local(oldest + w1, span > 3600.0) };
                ui.label(small(right));
            });
        });
    }

    /// The transmissions on the timeline — its whole window, newest first; a
    /// click plays one. Drawn row by row as they scroll into view, so a day
    /// of a busy band costs no more than a few minutes of it.
    fn timeshift_list(
        &mut self,
        ui: &mut egui::Ui,
        oldest: f64,
        total: f64,
        at: f64,
        win: (f64, f64),
        cmds: &mut Vec<Command>,
    ) {
        use crate::theme::ThemedScroll;
        const ROW: f32 = 18.0;
        let (a, b) = (oldest + win.0, oldest + win.1);
        let ts = &mut self.timeshift_ui;
        let rows: Vec<usize> =
            (0..ts.marks.len()).rev().filter(|&i| ts.marks[i].end_s >= a && ts.marks[i].start_s <= b).collect();
        if rows.is_empty() {
            ui.label(RichText::new(tr!("timeshift-list-empty")).size(10.5).color(crate::theme::gray(140)));
            return;
        }
        let mut area = egui::ScrollArea::vertical().id_salt("timeshift-list").max_height(180.0).auto_shrink([false, true]);
        // One mark only, a frame, where the timeline's line is: the transmission
        // playing, or between transmissions the nearest one. For a moment after a
        // click on the timeline or on a row, the one nearest the click instead,
        // kept centred while the seek lands and a zoomed window moves to it.
        if ts.scroll_to.is_some_and(|(_, when)| when.elapsed() > Duration::from_millis(1500)) {
            ts.scroll_to = None;
        }
        let reference = ts.scroll_to.map_or(at, |(to, _)| to);
        let off = |m: &Mark| {
            if reference < m.start_s {
                m.start_s - reference
            } else if reference > m.end_s {
                reference - m.end_s
            } else {
                0.0
            }
        };
        let framed = rows
            .iter()
            .enumerate()
            .min_by(|x, y| off(&ts.marks[*x.1]).total_cmp(&off(&ts.marks[*y.1])))
            .map(|(k, &i)| (k, ts.marks[i].start_s));
        if let Some((k, start)) = framed {
            let top = k as f32 * (ROW + ui.spacing().item_spacing.y);
            let moved = ts.framed != Some(start);
            let out_of_sight = ts.list_view.is_some_and(|(o, h)| top < o || top + ROW > o + h);
            // Centred after a click; otherwise brought into sight only when the
            // frame moves on and has gone out of it, so a list being browsed stays put.
            if ts.scroll_to.is_some() || (moved && out_of_sight) {
                area = area.vertical_scroll_offset((top - 90.0 + ROW / 2.0).max(0.0));
            }
            ts.framed = Some(start);
        }
        let framed = framed.map(|(_, start)| start);
        let marks = &ts.marks;
        let mut clicked = None;
        let out = area.show_rows_themed(ui, ROW, rows.len(), |ui, range| {
            for k in range {
                let i = rows[k];
                let m = &marks[i];
                let (r, resp) =
                    ui.allocate_exact_size(egui::vec2(ui.available_width(), ROW), egui::Sense::click());
                let p = ui.painter_at(r);
                if resp.hovered() {
                    p.rect_filled(r, 2.0, ui.visuals().widgets.hovered.weak_bg_fill);
                } else if k % 2 == 1 {
                    p.rect_filled(r, 0.0, ui.visuals().faint_bg_color);
                }
                if framed == Some(m.start_s) {
                    p.rect_stroke(
                        r.shrink(1.0),
                        2.0,
                        egui::Stroke::new(2.0, crate::theme::ALERT()),
                        egui::StrokeKind::Inside,
                    );
                }
                let text = ui.visuals().text_color();
                let y = r.center().y;
                let mono = egui::FontId::monospace(11.0);
                p.text(egui::pos2(r.left() + 4.0, y), egui::Align2::LEFT_CENTER, local(m.start_s, true), mono.clone(), text);
                p.text(
                    egui::pos2(r.left() + 116.0, y),
                    egui::Align2::LEFT_CENTER,
                    span_text(m.end_s - m.start_s),
                    egui::FontId::proportional(10.5),
                    crate::theme::gray(160),
                );
                p.text(
                    egui::pos2(r.left() + 186.0, y),
                    egui::Align2::LEFT_CENTER,
                    format!("{:.4}", m.dial_hz / 1e6),
                    mono,
                    text,
                );
                p.text(
                    egui::pos2(r.left() + 252.0, y),
                    egui::Align2::LEFT_CENTER,
                    &m.name,
                    egui::FontId::proportional(11.0),
                    channel_colour(&m.name),
                );
                if resp.on_hover_cursor(egui::CursorIcon::PointingHand).clicked() {
                    cmds.push(Command::Playback(PlaybackCommand::Seek((m.start_s - oldest - 0.5).clamp(0.0, total))));
                    clicked = Some(m.start_s);
                }
            }
        });
        ts.list_view = Some((out.state.offset.y, out.inner_rect.height()));
        if let Some(start) = clicked {
            ts.scroll_to = Some((start, Instant::now()));
        }
    }

    /// The I/Q buffer section of this receiver's Audio settings.
    #[cfg(not(target_arch = "wasm32"))]
    pub(in crate::app) fn timeshift_settings(&self, ui: &mut egui::Ui) {
        ui.add_space(10.0);
        ui.label(RichText::new(tr!("timeshift-settings")).strong());
        ui.add(
            egui::Label::new(RichText::new(tr!("timeshift-settings-why")).size(10.5).color(crate::theme::gray(140)))
                .wrap(),
        );
        ui.add_space(2.0);
        if self.ctrl.engine_is_remote() {
            ui.label(RichText::new(tr!("timeshift-remote")).size(10.5).color(crate::theme::gray(140)));
            return;
        }
        if self.plays_timeshift() {
            ui.label(RichText::new(tr!("timeshift-plays-back")).size(10.5).color(crate::theme::gray(140)));
            return;
        }
        let ts = &self.state.timeshift;
        // Edit the newest of: what is waiting to be sent, what the engine runs.
        let mut cfg = self.timeshift_ui.pending.borrow().clone().unwrap_or_else(|| ts.config.clone());
        let before = cfg.clone();

        ui.checkbox(&mut cfg.enabled, tr!("timeshift-enabled"));

        // The folder, and what it is on.
        let root = sdroxide_config::timeshift_root(&cfg);
        ui.horizontal_wrapped(|ui| {
            ui.label(RichText::new(tr!("settings-general-folder")).size(11.0).color(crate::theme::gray(150)));
            ui.label(RichText::new(root.display().to_string()).size(10.5).monospace().color(crate::theme::gray(180)));
            if crate::chrome::chip(ui, false, RichText::new(tr!("settings-general-choose")).size(10.5))
                .on_hover_text(tr!("timeshift-choose-hint"))
                .clicked()
            {
                let mut dialog = rfd::FileDialog::new();
                if let Some(parent) = root.parent() {
                    dialog = dialog.set_directory(parent);
                }
                if let Some(picked) = dialog.pick_folder() {
                    cfg.dir = picked.display().to_string();
                }
            }
            if !cfg.dir.is_empty()
                && crate::chrome::chip(ui, false, RichText::new(tr!("settings-general-default")).size(10.5)).clicked()
            {
                cfg.dir.clear();
            }
        });
        let info = {
            let mut cache = self.timeshift_ui.drive.borrow_mut();
            let stale = cache.as_ref().is_none_or(|(p, t, _)| *p != root || t.elapsed() > Duration::from_secs(5));
            if stale {
                *cache = Some((root.clone(), Instant::now(), sdroxide_config::disk::drive_info(&root)));
            }
            cache.as_ref().map(|c| c.2.clone())
        };
        let rate = self.state.sample_rate.max(0.0);
        let ratio_now = if ts.ratio > 0.0 { ts.ratio as f64 } else { 0.0 };
        if let Some(info) = info {
            use sdroxide_config::disk::DriveKind;
            let free = info.free_bytes.map(|f| tr!("timeshift-free", size = size(f as f64))).unwrap_or_default();
            let root_name = info.root.clone().unwrap_or_else(|| root.display().to_string());
            let (text, warn) = match (info.kind, info.system) {
                (_, true) => (tr!("timeshift-drive-system", drive = root_name), true),
                (DriveKind::Hdd, _) => (tr!("timeshift-drive-hdd", drive = root_name), false),
                (DriveKind::Ssd, _) => {
                    // What a year of it would write: the rate, two bytes a
                    // sample, the compression seen (or the worse of the two
                    // measured here when nothing has been written yet).
                    let ratio = if ratio_now > 0.0 { ratio_now } else { 0.45 };
                    let tb = rate * 2.0 * ratio * 86_400.0 * 365.0 / 1e12;
                    (tr!("timeshift-drive-ssd", drive = root_name, tb = format!("{tb:.0}")), true)
                }
                (DriveKind::Unknown, _) => (tr!("timeshift-drive-unknown", drive = root_name), true),
            };
            let color = if warn { crate::theme::ALERT() } else { crate::theme::GREEN() };
            let line = if free.is_empty() { text } else { format!("{text} · {free}") };
            ui.add(egui::Label::new(RichText::new(line).size(10.5).color(color)).wrap());
        }

        ui.horizontal_wrapped(|ui| {
            ui.label(RichText::new(tr!("timeshift-keep")).size(11.0).color(crate::theme::gray(150)));
            for h in TimeShiftConfig::hour_choices() {
                if crate::chrome::chip(ui, cfg.hours() == h, format!("{h} h")).clicked() {
                    cfg.hours = h;
                }
            }
        });
        ui.horizontal_wrapped(|ui| {
            ui.label(RichText::new(tr!("timeshift-record")).size(11.0).color(crate::theme::gray(150)));
            if crate::chrome::chip(ui, cfg.mode == TimeShiftMode::Continuous, tr!("timeshift-continuous"))
                .on_hover_text(tr!("timeshift-continuous-hint"))
                .clicked()
            {
                cfg.mode = TimeShiftMode::Continuous;
            }
            if crate::chrome::chip(ui, cfg.mode == TimeShiftMode::Squelch, tr!("timeshift-squelch"))
                .on_hover_text(tr!("timeshift-squelch-hint"))
                .clicked()
            {
                cfg.mode = TimeShiftMode::Squelch;
            }
        });
        ui.checkbox(&mut cfg.hide_voiceless, tr!("timeshift-hide-voiceless"))
            .on_hover_text(tr!("timeshift-hide-voiceless-hint"));
        ui.checkbox(&mut cfg.hide_quiet, tr!("timeshift-hide-quiet"))
            .on_hover_text(tr!("timeshift-hide-quiet-hint"));
        if rate > 96_000.0 {
            let raw = rate * 2.0 * cfg.hours() as f64 * 3600.0;
            let text = if ratio_now > 0.0 {
                tr!("timeshift-estimate", size = size(raw * ratio_now), hours = cfg.hours())
            } else {
                tr!("timeshift-estimate-range", low = size(raw * 0.2), high = size(raw * 0.45), hours = cfg.hours())
            };
            let text = if cfg.mode == TimeShiftMode::Squelch { tr!("timeshift-estimate-squelch", most = text) } else { text };
            ui.label(RichText::new(text).size(10.5).color(crate::theme::gray(160)));
        }

        // What the recorder says.
        let status = if let Some(e) = &ts.error {
            Some((e.clone(), crate::theme::ALERT()))
        } else if ts.running {
            let held = if ts.oldest_unix > 0 {
                tr!("timeshift-held-from", from = local(ts.oldest_unix as f64, true))
            } else {
                String::new()
            };
            let what = if ts.writing { tr!("timeshift-writing") } else { tr!("timeshift-waiting") };
            let mut line = format!("{what} · {} {held}", size(ts.bytes as f64));
            if ts.ratio > 0.0 {
                line.push_str(&format!(" · {:.0} %", ts.ratio * 100.0));
            }
            if ts.dropped > 0 {
                line.push_str(&format!(" · {}", tr!("timeshift-dropped", n = ts.dropped)));
            }
            Some((line, if ts.writing { crate::theme::GREEN() } else { crate::theme::gray(170) }))
        } else {
            None
        };
        if let Some((line, color)) = status {
            ui.add(egui::Label::new(RichText::new(line).size(10.5).color(color)).wrap());
        }

        if cfg != before {
            *self.timeshift_ui.pending.borrow_mut() = Some(cfg);
        }
    }

    #[cfg(target_arch = "wasm32")]
    pub(in crate::app) fn timeshift_settings(&self, _ui: &mut egui::Ui) {}
}

/// The settings panel of the "I/Q buffer playback" interface: which receiver's
/// buffer this radio plays.
pub(in crate::app) fn settings_timeshift_play_tab(
    ui: &mut egui::Ui,
    radio_edit: &mut Option<sdroxide_types::RadioConfig>,
    roster: &[super::RadioChip],
    own_id: u32,
) {
    let Some(cfg) = radio_edit.as_mut() else {
        ui.label(tr!("settings-radio-waiting-configuration-machine-radio-attached"));
        return;
    };
    ui.add_space(6.0);
    ui.add(egui::Label::new(RichText::new(tr!("timeshift-play-why")).size(10.5).color(crate::theme::gray(150))).wrap());
    ui.add_space(4.0);
    let others: Vec<&super::RadioChip> =
        roster.iter().filter(|c| c.station.is_empty() && c.id != own_id).collect();
    let current = cfg.timeshift_play.source_radio;
    let name_of = |id: u32| {
        others
            .iter()
            .find(|c| c.station_id == id)
            .map(|c| format!("{} ({})", c.display_name(), id))
            .unwrap_or_else(|| format!("radio {id}"))
    };
    ui.horizontal(|ui| {
        ui.label(tr!("timeshift-play-source"));
        egui::ComboBox::from_id_salt("timeshift-play-source")
            .selected_text(name_of(current))
            .show_ui(ui, |ui| {
                for c in &others {
                    ui.selectable_value(
                        &mut cfg.timeshift_play.source_radio,
                        c.station_id,
                        format!("{} ({})", c.display_name(), c.station_id),
                    );
                }
            });
    });
    ui.add(egui::Label::new(RichText::new(tr!("timeshift-play-note")).size(10.5).color(crate::theme::gray(140))).wrap());
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_list_reads_and_the_steps_find_their_neighbours() {
        let marks = parse_marks("1000\t3000\t145500000\tSR9P\n10000\t12500\t438125000\tSR9US [DMR]\tdata\nbad line\n");
        assert_eq!(marks.len(), 2);
        assert_eq!(marks[1].name, "SR9US [DMR]");
        assert!(marks[1].data && !marks[0].data);
        let quiet = parse_marks("1000\t3000\t145500000\tSR9P\tquiet\n");
        assert!(quiet[0].quiet && !quiet[0].data && quiet[0].name == "SR9P");
        assert_eq!(marks[0].start_s, 1.0);
        // Forward from before the first, and from inside it.
        assert_eq!(neighbour(&marks, 0.0, true).map(|m| m.start_s), Some(1.0));
        assert_eq!(neighbour(&marks, 1.2, true).map(|m| m.start_s), Some(10.0));
        // Back from well into the second goes to its own start...
        assert_eq!(neighbour(&marks, 12.0, false).map(|m| m.start_s), Some(10.0));
        // ...and from just after its start, to the one before.
        assert_eq!(neighbour(&marks, 10.5, false).map(|m| m.start_s), Some(1.0));
        assert_eq!(neighbour(&marks, 1.5, false), None);
    }

    /// SP9TKN, 2026-11-28: one transmission, then the next newer one in the list.
    #[test]
    fn a_played_transmission_goes_on_to_the_next_newer_one() {
        let marks = parse_marks("1000\t3000\t145500000\tA\n10000\t12500\t145500000\tB\n20000\t21000\t438125000\tC\n");
        let a = (1.0, 3.0);
        // Still in it, and in its tail: wait.
        assert_eq!(after_played(&marks, a, 2.5), AfterPlayed::Wait);
        assert_eq!(after_played(&marks, a, 3.5), AfterPlayed::Wait);
        // Played out: the next newer, B, skipping the gap.
        assert!(matches!(after_played(&marks, a, 3.9), AfterPlayed::Go(m) if m.name == "B"));
        // After the newest, C: nothing newer, it plays on as before.
        assert_eq!(after_played(&marks, (20.0, 21.0), 21.9), AfterPlayed::Forget);
        // Moved away by hand - far ahead, or back before it: stop following.
        assert_eq!(after_played(&marks, a, 30.0), AfterPlayed::Forget);
        assert_eq!(after_played(&marks, a, 0.5), AfterPlayed::Forget);
    }

    #[test]
    fn the_timeline_window_stays_inside_the_buffer() {
        assert_eq!(window(1000.0, 500.0, 0.0), (0.0, 1000.0));
        assert_eq!(window(1000.0, 500.0, 2000.0), (0.0, 1000.0));
        assert_eq!(window(1000.0, 500.0, 100.0), (450.0, 550.0));
        assert_eq!(window(1000.0, 10.0, 100.0), (0.0, 100.0));
        assert_eq!(window(1000.0, 990.0, 100.0), (900.0, 1000.0));
        // The scanner page's colour for the same name: hsl(h,85%,55%).
        assert_eq!(channel_colour(""), channel_colour("?"));
        let c = channel_colour("SR9P");
        assert!(c.r() != c.g() || c.g() != c.b());
    }
}
