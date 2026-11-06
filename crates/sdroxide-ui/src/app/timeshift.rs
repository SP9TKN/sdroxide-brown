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
}

/// The lines of `transmissions.tsv`: start and end in Unix ms, the dial in Hz,
/// the memory channel's name.
pub(in crate::app) fn parse_marks(text: &str) -> Vec<Mark> {
    text.lines()
        .filter_map(|l| {
            let mut it = l.splitn(4, '\t');
            let start: i64 = it.next()?.parse().ok()?;
            let end: i64 = it.next()?.parse().ok()?;
            let dial: f64 = it.next()?.parse().ok()?;
            Some(Mark {
                start_s: start as f64 / 1000.0,
                end_s: end as f64 / 1000.0,
                dial_hz: dial,
                name: it.next().unwrap_or("").trim().to_string(),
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

/// The screen's own state: the list read from disk, what the folder is on.
#[derive(Default)]
pub(in crate::app) struct TimeShiftUi {
    marks: Vec<Mark>,
    marks_read: Option<Instant>,
    /// The timeline position under the pointer while it is being dragged.
    scrub: Option<f64>,
    show_list: bool,
    /// What the settings page last learnt about the chosen folder's drive,
    /// and when — asked again every few seconds, not every frame.
    #[cfg(not(target_arch = "wasm32"))]
    drive: RefCell<Option<(PathBuf, Instant, sdroxide_config::disk::DriveInfo)>>,
    /// Settings changed on the page, waiting for `&mut self` to be sent.
    pub(in crate::app) pending: RefCell<Option<TimeShiftConfig>>,
    /// The hold last asked of this tab's playback (see `set_timeshift_hold`).
    hold_sent: Option<bool>,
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
        self.timeshift_ui.marks = parse_marks(&text);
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
            let n = self.timeshift_ui.marks.len();
            if crate::chrome::chip(ui, self.timeshift_ui.show_list, tr!("timeshift-list", n = n)).clicked() {
                self.timeshift_ui.show_list = !self.timeshift_ui.show_list;
            }
        });

        self.timeshift_timeline(ui, oldest, total, pos, cmds);

        if self.timeshift_ui.show_list {
            self.timeshift_list(ui, oldest, total, at, cmds);
        }
        if let Some(f) = &st.fault {
            ui.label(RichText::new(f).size(10.5).color(crate::theme::ALERT()));
        }
    }

    /// The whole buffer as a bar: transmissions as marks, the playback position
    /// as a line. Click or drag to go anywhere.
    fn timeshift_timeline(
        &mut self,
        ui: &mut egui::Ui,
        oldest: f64,
        total: f64,
        pos: f64,
        cmds: &mut Vec<Command>,
    ) {
        let w = ui.available_width().max(120.0);
        let (rect, resp) = ui.allocate_exact_size(egui::vec2(w, 24.0), egui::Sense::click_and_drag());
        let painter = ui.painter_at(rect);
        painter.rect_filled(rect, 3.0, crate::theme::INPUT_BG());
        painter.rect_stroke(rect, 3.0, egui::Stroke::new(1.0, crate::theme::LINE()), egui::StrokeKind::Inside);
        if total <= 0.0 {
            return;
        }
        let x_of = |t: f64| rect.left() + ((t / total).clamp(0.0, 1.0) as f32) * rect.width();
        let band = egui::Rangef::new(rect.top() + 5.0, rect.bottom() - 5.0);
        for m in &self.timeshift_ui.marks {
            let (a, b) = (m.start_s - oldest, m.end_s - oldest);
            if b < 0.0 || a > total {
                continue;
            }
            let (x0, x1) = (x_of(a), x_of(b).max(x_of(a) + 1.0));
            painter.rect_filled(
                egui::Rect::from_x_y_ranges(egui::Rangef::new(x0, x1), band),
                0.0,
                crate::theme::CYAN_DIM(),
            );
        }
        // Hour ticks, so the bar reads as a clock.
        let first_hour = (oldest / 3600.0).ceil() * 3600.0;
        let mut h = first_hour;
        while h < oldest + total {
            let x = x_of(h - oldest);
            painter.line_segment(
                [egui::pos2(x, rect.bottom() - 4.0), egui::pos2(x, rect.bottom())],
                egui::Stroke::new(1.0, crate::theme::gray(120)),
            );
            h += 3600.0;
        }
        let x = x_of(pos);
        painter.line_segment(
            [egui::pos2(x, rect.top()), egui::pos2(x, rect.bottom())],
            egui::Stroke::new(2.0, crate::theme::ALERT()),
        );
        let to_pos = |p: egui::Pos2| (((p.x - rect.left()) / rect.width()).clamp(0.0, 1.0) as f64) * total;
        if let Some(p) = resp.hover_pos() {
            let t = to_pos(p);
            let near = self
                .timeshift_ui
                .marks
                .iter()
                .find(|m| m.start_s - oldest <= t + total * 0.004 && m.end_s - oldest >= t - total * 0.004);
            let mut text = local(oldest + t, true);
            if let Some(m) = near {
                text.push_str(&format!("\n{:.4} MHz  {}", m.dial_hz / 1e6, m.name));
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
            }
            self.timeshift_ui.scrub = None;
        }
    }

    /// The transmissions in the buffer, newest first; a click plays one.
    fn timeshift_list(&mut self, ui: &mut egui::Ui, oldest: f64, total: f64, at: f64, cmds: &mut Vec<Command>) {
        let marks: Vec<Mark> =
            self.timeshift_ui.marks.iter().rev().filter(|m| m.end_s >= oldest).take(400).cloned().collect();
        if marks.is_empty() {
            ui.label(RichText::new(tr!("timeshift-list-empty")).size(10.5).color(crate::theme::gray(140)));
            return;
        }
        egui::ScrollArea::vertical().max_height(180.0).auto_shrink([false, true]).show(ui, |ui| {
            egui::Grid::new("timeshift-marks").num_columns(4).spacing([14.0, 2.0]).striped(true).show(ui, |ui| {
                for m in &marks {
                    let here = at >= m.start_s - 0.5 && at <= m.end_s + 0.5;
                    let when = RichText::new(local(m.start_s, true)).monospace().size(11.0);
                    let when = if here { when.color(crate::theme::ALERT()).strong() } else { when };
                    if ui.add(egui::Label::new(when).sense(egui::Sense::click())).clicked() {
                        cmds.push(Command::Playback(PlaybackCommand::Seek(
                            (m.start_s - oldest - 0.5).clamp(0.0, total),
                        )));
                    }
                    ui.label(RichText::new(span_text(m.end_s - m.start_s)).size(10.5).color(crate::theme::gray(160)));
                    ui.label(RichText::new(format!("{:.4}", m.dial_hz / 1e6)).monospace().size(11.0));
                    ui.label(RichText::new(&m.name).size(11.0).color(crate::theme::CYAN_DIM()));
                    ui.end_row();
                }
            });
        });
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
        let marks = parse_marks("1000\t3000\t145500000\tSR9P\n10000\t12500\t438125000\tSR9US [DMR]\nbad line\n");
        assert_eq!(marks.len(), 2);
        assert_eq!(marks[1].name, "SR9US [DMR]");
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
}
