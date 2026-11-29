//! Another radio's I/Q buffer, played back as a front end.
//!
//! To the engine this is a receiver like any other: samples at the recorded
//! rate, paced to the wall clock, on a centre that moves when the recording
//! moved. Each retune is handed over through [`IqSource::poll_control`] before
//! the first sample received after it — `read` returns nothing while one is
//! waiting, and the engine's loop takes the control updates ahead of the next
//! read — so the dial changes exactly where the scanner hopped.
//!
//! The transport bar drives it through the playback commands every playback
//! uses: PAUSE, and SEEK in seconds from the oldest sample held. Its status
//! carries the oldest moment in its stamp, which is how the screen turns a
//! position into a time of day.
//!
//! It also plays the list of transmissions one after another (SP9TKN, 2026-11-28): once the
//! transmission it was in has played out, it goes on to the next newer one the list shows,
//! wherever the playback is driven from — the window, the web page, or nobody looking.

use std::path::{Path, PathBuf};
use std::time::{Duration, Instant};

use sdroxide_types::{Mode, PlaybackCommand, PlaybackStatus, RecordingStamp};

use super::cursor::{Cursor, Step};
use crate::source::{ControlUpdate, IqSource, Throttle};
use crate::{Complex32, RadioError, Result};

/// Where a fresh playback starts: this far behind the newest sample, so the
/// recorder's once-a-second writes do not leave it waiting at every step.
pub const LIVE_CUSHION_US: i64 = 3_000_000;

/// How far past a transmission's end the playback goes before moving on to the next one: the
/// tail of the last word, and a moment of quiet to tell the two apart.
const ADVANCE_TAIL_US: i64 = 800_000;
/// Past this much more, the position was not played there (a step, the timeline): no move.
const ADVANCE_WINDOW_US: i64 = 5_000_000;
/// The next transmission starts this much before it, as a click on its row does.
const ADVANCE_LEAD_US: i64 = 500_000;
/// The most a read hands out, in seconds of signal (SP9TKN, 2026-11-29): what the RTL-SDR hands
/// the engine live, one 16 KiB USB transfer (8192 samples at 250 kS/s, 32.8 ms).
///
/// A whole engine buffer at once (16384 samples, 0.13 s at 125 kS/s) sent 7 frames a second
/// with 8 waterfall rows each: the picture moved in jumps. 20 ms pieces (sp9tkn.40) sent 1 and
/// 2 rows by turns, an uneven step the user saw as flicker; measured on his buffer, the rows
/// themselves were the same at every piece size, only the cadence changed. The live dongle's
/// own block gives two rows a frame, steadily, as the live tabs show it.
const PIECE_S: f64 = 8192.0 / 250_000.0;

/// How often the position is checked against the list, and the list read again.
const FOLLOW_EVERY: Duration = Duration::from_millis(200);
const MARKS_EVERY: Duration = Duration::from_secs(5);

/// What to do once the transmission `was` (start, end; Unix microseconds) has been playing and
/// the position is now `at`.
#[derive(Debug, PartialEq)]
enum AfterPlayed {
    /// Still in it, or not yet past its tail.
    Wait,
    /// Played out: go to the next newer one in the list, which starts here.
    Go(i64),
    /// Played out with nothing newer in the list (it plays on, as before), or the position
    /// is not where playing would have taken it: stop following.
    Forget,
}

/// Samples in one piece handed out (see [`PIECE_S`]); never less than a small block.
fn piece_len(rate: f64) -> usize {
    ((rate * PIECE_S).round() as usize).max(256)
}

/// SP9TKN, 2026-11-28: "po zakonczonym odtwarzaniu nagrania odtwarzaj kolejne" - one
/// transmission, then the next newer one in the list, gaps and hidden ones skipped.
fn after_played(marks: &[(i64, i64)], was: (i64, i64), at: i64) -> AfterPlayed {
    if at < was.0 || at > was.1 + ADVANCE_TAIL_US + ADVANCE_WINDOW_US {
        return AfterPlayed::Forget;
    }
    if at < was.1 + ADVANCE_TAIL_US {
        return AfterPlayed::Wait;
    }
    match marks.iter().filter(|m| m.0 > was.0 + 10_000).map(|m| m.0).min() {
        Some(start) => AfterPlayed::Go(start),
        None => AfterPlayed::Forget,
    }
}

pub struct TimeShiftSource {
    cur: Cursor,
    label: String,
    source_radio: u32,
    rate: f64,
    center_hz: f64,
    dial_hz: f64,
    mode: Option<Mode>,
    /// The front end's gain when the samples now playing were received.
    gain_db: Option<f32>,
    paused: bool,
    /// Held while nobody is looking (see `PlaybackCommand::Hold`).
    held: bool,
    throttle: Throttle,
    pending: Vec<ControlUpdate>,
    scratch: Vec<f32>,
    span: (i64, i64),
    span_at: Instant,
    fault: Option<String>,
    /// The buffer's folder, for its list of transmissions.
    dir: PathBuf,
    /// The listed transmissions (start, end; Unix microseconds), as the played radio's
    /// settings show them, and when they were read.
    marks: Vec<(i64, i64)>,
    marks_at: Option<Instant>,
    follow_at: Instant,
    /// The listed transmission the playback is in or has just played, followed so the next
    /// newer one plays after it.
    playing: Option<(i64, i64)>,
    /// The most samples one read hands out (see [`PIECE_S`]).
    piece: usize,
}

impl TimeShiftSource {
    /// Open the buffer in `dir` (radio `source_radio`'s), a few seconds behind
    /// its newest sample.
    pub fn open(dir: &Path, label: String, source_radio: u32) -> Result<TimeShiftSource> {
        let mut cur = Cursor::open(dir).map_err(|e| {
            RadioError::Msg(format!(
                "the I/Q buffer of radio {source_radio} ({}) cannot be read: {e}. Turn the \
                 buffer on in that radio's Settings → Audio, or pick another radio here",
                dir.display()
            ))
        })?;
        let span = cur.span_us().unwrap_or((0, 0));
        cur.seek(span.1 - LIVE_CUSHION_US)?;
        let rate = cur.rate_hz.max(1) as f64;
        let mut src = TimeShiftSource {
            cur,
            label,
            source_radio,
            rate,
            center_hz: 0.0,
            dial_hz: 0.0,
            mode: None,
            gain_db: None,
            paused: false,
            held: false,
            throttle: Throttle::new(rate),
            pending: Vec::new(),
            scratch: Vec::new(),
            span,
            span_at: Instant::now(),
            fault: None,
            dir: dir.to_path_buf(),
            marks: Vec::new(),
            marks_at: None,
            follow_at: Instant::now(),
            playing: None,
            piece: piece_len(rate),
        };
        src.take_tunes(true);
        Ok(src)
    }

    /// Read the list of transmissions again, without what the played radio's settings hide
    /// (the same list the window and the web page show).
    fn refresh_marks(&mut self) {
        if self.marks_at.is_some_and(|t| t.elapsed() < MARKS_EVERY) {
            return;
        }
        self.marks_at = Some(Instant::now());
        let cfg = sdroxide_config::Store::radio(self.source_radio).load_timeshift_config();
        self.marks = super::format::read_marks(&self.dir)
            .into_iter()
            .filter(|m| !(cfg.hide_voiceless && m.kind == "data") && !(cfg.hide_quiet && m.kind == "quiet"))
            .map(|m| (m.start_ms * 1000, m.end_ms * 1000))
            .collect();
    }

    /// One transmission played, then the next newer in the list (SP9TKN, 2026-11-28).
    /// Called while playing only: paused or held, the position does not move.
    fn follow_transmissions(&mut self) {
        if self.follow_at.elapsed() < FOLLOW_EVERY {
            return;
        }
        self.follow_at = Instant::now();
        self.refresh_marks();
        let at = self.cur.position_us();
        if let Some(&m) = self.marks.iter().find(|m| at >= m.0 && at <= m.1) {
            self.playing = Some(m);
            return;
        }
        let Some(was) = self.playing else { return };
        match after_played(&self.marks, was, at) {
            AfterPlayed::Wait => {}
            AfterPlayed::Forget => self.playing = None,
            AfterPlayed::Go(start) => {
                self.playing = None;
                // Never back: with the next one this close, it is reached by playing on.
                let to = start - ADVANCE_LEAD_US;
                if to > at && self.cur.seek(to).is_ok() {
                    self.take_tunes(true);
                    self.throttle = Throttle::new(self.rate);
                }
            }
        }
    }

    /// Turn the retunes the cursor met into control updates: the centre first
    /// (the engine adopts it and clamps the dial into the new span), then the
    /// dial and the mode. `force` sends them even when unchanged — after a
    /// seek, so the dial goes back to the recording's from wherever it was
    /// turned to.
    fn take_tunes(&mut self, force: bool) {
        let tunes = self.cur.take_tunes();
        let Some(last) = tunes.last() else { return };
        let mode = Mode::ALL.iter().copied().find(|m| m.label() == last.mode);
        if force || (last.center_hz - self.center_hz).abs() >= 0.5 {
            self.pending.push(ControlUpdate::Center(last.center_hz));
        }
        if force || (last.dial_hz - self.dial_hz).abs() >= 0.5 {
            self.pending.push(ControlUpdate::Freq(last.dial_hz));
        }
        if let Some(m) = mode
            && (force || Some(m) != self.mode)
        {
            self.pending.push(ControlUpdate::Mode(m));
        }
        self.center_hz = last.center_hz;
        self.dial_hz = last.dial_hz;
        self.gain_db = last.gain_db;
        if mode.is_some() {
            self.mode = mode;
        }
    }

    fn refresh_span(&mut self) {
        if self.span_at.elapsed() >= Duration::from_secs(1) {
            if let Some(s) = self.cur.span_us() {
                self.span = s;
            }
            self.span_at = Instant::now();
        }
    }
}

impl IqSource for TimeShiftSource {
    fn sample_rate(&self) -> f64 {
        self.rate
    }

    fn center_hz(&self) -> f64 {
        self.center_hz
    }

    /// A recording is where it was made: the only centre it can take is its
    /// own. Anything else is refused, and the engine puts the dial back.
    fn set_center_hz(&mut self, hz: f64) -> Result<()> {
        if (hz - self.center_hz).abs() < 1.0 || self.center_hz == 0.0 {
            return Ok(());
        }
        Err(RadioError::Msg(
            "a recording cannot be retuned — tune inside the recorded span, or move the \
             playback to where the receiver was"
                .into(),
        ))
    }

    fn read(&mut self, buf: &mut [Complex32]) -> Result<usize> {
        self.refresh_span();
        // A retune not yet taken: hand nothing out until the engine has it,
        // so no sample after the hop is demodulated on the old frequency.
        if !self.pending.is_empty() {
            return Ok(0);
        }
        // Paused, or held while nobody is looking: hand out nothing at all. A
        // stream of silence would cost the whole receive chain — demodulator,
        // noise reduction, resampler, the decoders — for a picture and a sound
        // nobody takes; nothing costs only this loop's wait.
        if self.paused || self.held {
            std::thread::sleep(Duration::from_millis(50));
            self.throttle = Throttle::new(self.rate);
            return Ok(0);
        }
        // Played one out: on to the next one, its retune handed over first.
        self.follow_transmissions();
        if !self.pending.is_empty() {
            return Ok(0);
        }
        self.scratch.clear();
        let piece = buf.len().min(self.piece);
        match self.cur.read(piece, &mut self.scratch) {
            Ok(Step::Samples(n)) => {
                for (s, p) in buf[..n].iter_mut().zip(self.scratch.chunks_exact(2)) {
                    *s = Complex32::new(p[0], p[1]);
                }
                self.fault = None;
                self.throttle.pace(n);
                Ok(n)
            }
            Ok(Step::Retuned) => {
                self.take_tunes(false);
                Ok(0)
            }
            Ok(Step::Waiting) => {
                // At the newest sample: wait for the recorder, and start the
                // pacing over so the wait is not made up for in a burst.
                std::thread::sleep(Duration::from_millis(20));
                self.throttle = Throttle::new(self.rate);
                Ok(0)
            }
            Err(e) => {
                self.fault = Some(e.to_string());
                std::thread::sleep(Duration::from_millis(100));
                self.throttle = Throttle::new(self.rate);
                Ok(0)
            }
        }
    }

    fn describe(&self) -> String {
        format!("{} ({:.3} Msps)", self.label, self.rate / 1e6)
    }

    /// The gain recorded with the samples, so the S-meter takes off what it
    /// took off on the air and reads the same.
    fn rx_gain_db(&self) -> Option<f32> {
        self.gain_db
    }

    fn poll_control(&mut self) -> Vec<ControlUpdate> {
        std::mem::take(&mut self.pending)
    }

    fn playback_status(&self) -> Option<PlaybackStatus> {
        let (oldest, newest) = self.span;
        let pos = self.cur.position_us();
        Some(PlaybackStatus {
            name: self.label.clone(),
            position_s: ((pos - oldest) as f64 / 1e6).max(0.0),
            duration_s: Some(((newest - oldest) as f64 / 1e6).max(0.0)),
            paused: self.paused,
            looping: false,
            ended: false,
            rate_hz: self.rate as u32,
            channels: 2,
            stamp: Some(RecordingStamp {
                unix: oldest.div_euclid(1_000_000),
                freq_hz: self.dial_hz,
                mode: self.mode,
                radio: self.source_radio,
            }),
            fault: self.fault.clone(),
        })
    }

    fn playback_control(&mut self, cmd: &PlaybackCommand) -> Result<()> {
        match cmd {
            PlaybackCommand::Pause(p) => {
                self.paused = *p;
                self.throttle = Throttle::new(self.rate);
            }
            PlaybackCommand::Hold(h) => {
                self.held = *h;
                self.throttle = Throttle::new(self.rate);
            }
            PlaybackCommand::Seek(secs) => {
                self.span_at = Instant::now() - Duration::from_secs(5);
                self.refresh_span();
                let t = self.span.0 + (secs.max(0.0) * 1e6) as i64;
                self.cur.seek(t)?;
                self.take_tunes(true);
                self.throttle = Throttle::new(self.rate);
                self.fault = None;
                // Moved by hand: what was playing is no longer followed.
                self.playing = None;
            }
            // Looping a buffer that keeps growing means nothing; stopping is
            // the engine's (it puts the radio's own interface back).
            _ => {}
        }
        Ok(())
    }
}

#[cfg(test)]
mod follow_tests {
    use super::{AfterPlayed, after_played, piece_len};

    /// SP9TKN, 2026-11-29: the signal in the live dongle's pieces, not whole engine buffers.
    #[test]
    fn the_playback_hands_out_small_pieces() {
        assert_eq!(piece_len(125_000.0), 4096);
        assert_eq!(piece_len(250_000.0), 8192, "as the dongle hands it out live");
        assert_eq!(piece_len(1_000.0), 256, "never a tiny piece");
    }

    /// SP9TKN, 2026-11-28: one transmission, then the next newer one in the list.
    #[test]
    fn a_played_transmission_goes_on_to_the_next_newer_one() {
        let s = 1_000_000;
        let marks = [(s, 3 * s), (10 * s, 12 * s + s / 2), (20 * s, 21 * s)];
        let a = (s, 3 * s);
        // Still in it, and in its tail: wait.
        assert_eq!(after_played(&marks, a, 2 * s + s / 2), AfterPlayed::Wait);
        assert_eq!(after_played(&marks, a, 3 * s + s / 2), AfterPlayed::Wait);
        // Played out: the next newer, skipping the gap.
        assert_eq!(after_played(&marks, a, 3 * s + 9 * s / 10), AfterPlayed::Go(10 * s));
        // After the newest: nothing newer, it plays on as before.
        assert_eq!(after_played(&marks, (20 * s, 21 * s), 21 * s + 9 * s / 10), AfterPlayed::Forget);
        // Not where playing would have taken it - far ahead, or back before it: no move.
        assert_eq!(after_played(&marks, a, 30 * s), AfterPlayed::Forget);
        assert_eq!(after_played(&marks, a, s / 2), AfterPlayed::Forget);
    }

    /// The list out of order (two writers) still goes to the next newer one.
    #[test]
    fn the_next_one_is_the_nearest_newer_not_the_next_line() {
        let s = 1_000_000;
        let marks = [(s, 3 * s), (20 * s, 21 * s), (10 * s, 12 * s)];
        assert_eq!(after_played(&marks, (s, 3 * s), 4 * s), AfterPlayed::Go(10 * s));
    }

    /// On a recorded buffer: two transmissions six seconds apart. Played from the first one's
    /// start, the playback is at the second one within about two seconds, not in the quiet gap.
    #[test]
    fn the_player_goes_on_to_the_next_transmission_by_itself() {
        use super::TimeShiftSource;
        use crate::source::IqSource;
        use crate::timeshift::format::read_marks;
        use crate::timeshift::format::Tune;
        use crate::timeshift::recorder::{Msg, RecConfig, Recorder};
        use crate::Complex32;
        use sdroxide_types::PlaybackCommand;

        let dir = std::env::temp_dir().join(format!("sdroxide-ts-follow-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        let cfg = RecConfig { dir: dir.clone(), keep_us: 3_600_000_000, squelch_mode: false, rate_hz: 250_000, radio: 1 };
        let mut rec = Recorder::start(cfg, None).unwrap();
        let block = vec![128u8; 2 * 25_000];
        let mut at = 1_794_334_920_000_000i64;
        let mut feed = |rec: &mut Recorder, blocks: usize| {
            for _ in 0..blocks {
                at += 100_000;
                rec.send_wait(Msg::U8 { wall_us: at, data: block.clone() });
            }
        };
        rec.send_wait(Msg::Tune(Tune {
            t_us: 0,
            center_hz: 145_500_000.0,
            dial_hz: 145_500_000.0,
            list_hz: None,
            mode: "NFM".into(),
            name: String::new(),
            gain_db: None,
        }));
        feed(&mut rec, 5);
        rec.send_wait(Msg::Gate(true));
        feed(&mut rec, 10);
        rec.send_wait(Msg::Gate(false));
        feed(&mut rec, 60);
        rec.send_wait(Msg::Gate(true));
        feed(&mut rec, 10);
        rec.send_wait(Msg::Gate(false));
        feed(&mut rec, 5);
        rec.finish();

        let marks = read_marks(&dir);
        assert_eq!(marks.len(), 2, "two transmissions listed: {marks:?}");
        let (first, second) = (marks[0].start_ms * 1000, marks[1].start_ms * 1000);

        let mut p = TimeShiftSource::open(&dir, "test".into(), 1).unwrap();
        let oldest = p.span.0;
        p.playback_control(&PlaybackCommand::Seek((first - oldest) as f64 / 1e6)).unwrap();
        let mut buf = vec![Complex32::new(0.0, 0.0); 8192];
        let t = std::time::Instant::now();
        let mut reached = false;
        while t.elapsed() < std::time::Duration::from_millis(3500) {
            let _ = p.poll_control();
            let n = p.read(&mut buf).unwrap();
            assert!(n <= piece_len(p.rate), "a piece of {n} samples");
            if p.cur.position_us() >= second - 600_000 {
                reached = true;
                break;
            }
        }
        let pos = p.cur.position_us();
        let _ = std::fs::remove_dir_all(&dir);
        assert!(reached, "still {:.1} s after the first start, the second is {:.1} s after it", (pos - first) as f64 / 1e6, (second - first) as f64 / 1e6);
        assert!(t.elapsed() >= std::time::Duration::from_millis(1500), "the first one was played out first");
    }
}


#[cfg(test)]
mod spectrum_probe {
    use super::TimeShiftSource;
    use crate::timeshift::format::Tune;
    use crate::timeshift::recorder::{Msg, RecConfig, Recorder};
    use sdroxide_types::{Command, DeviceCaps, SpectrumConfig};
    use std::time::{Duration, Instant};

    const RATE: u32 = 125_000;
    const CENTER: f64 = 438_350_000.0;
    const TONE: f64 = 438_362_500.0;

    /// Eight seconds of a tone 12.5 kHz above the centre, frequency-modulated a little, on the
    /// RTL byte grid, with noise.
    fn record(dir: &std::path::Path) {
        let _ = std::fs::remove_dir_all(dir);
        let cfg = RecConfig { dir: dir.to_path_buf(), keep_us: 3_600_000_000, squelch_mode: false, rate_hz: RATE, radio: 1 };
        let mut rec = Recorder::start(cfg, None).unwrap();
        rec.send_wait(Msg::Tune(Tune {
            t_us: 0,
            center_hz: CENTER,
            dial_hz: TONE,
            list_hz: None,
            mode: "NFM".into(),
            name: String::new(),
            gain_db: None,
        }));
        let mut at = 1_794_334_920_000_000i64;
        let mut phase = 0.0f64;
        let mut seed = 12345u32;
        let mut n = 0u64;
        for _ in 0..80 {
            let mut data = Vec::with_capacity(2 * 12_500);
            for _ in 0..12_500 {
                let t = n as f64 / RATE as f64;
                let f = (TONE - CENTER) + 2000.0 * (2.0 * std::f64::consts::PI * 700.0 * t).sin();
                phase += 2.0 * std::f64::consts::PI * f / RATE as f64;
                seed = seed.wrapping_mul(1_664_525).wrapping_add(1_013_904_223);
                let nz = ((seed >> 24) as f64 - 128.0) / 32.0;
                let i = 127.5 + 30.0 * phase.cos() + nz;
                let q = 127.5 + 30.0 * phase.sin() - nz;
                data.push(i.round().clamp(0.0, 255.0) as u8);
                data.push(q.round().clamp(0.0, 255.0) as u8);
                n += 1;
            }
            at += 100_000;
            rec.send_wait(Msg::U8 { wall_us: at, data });
        }
        rec.finish();
    }

    fn probe(dir: &std::path::Path, piece: usize) -> String {
        let mut src = TimeShiftSource::open(dir, "probe".into(), 1).unwrap();
        src.piece = piece;
        // From the start, not three seconds before the end.
        let oldest = src.span.0;
        let _ = oldest;
        let caps = DeviceCaps {
            driver: "timeshift".into(),
            label: "probe".into(),
            rx_channels: 1,
            sample_rates: vec![RATE as f64],
            freq_ranges_rx: vec![(0.0, 6e9)],
            ..DeviceCaps::default()
        };
        let mut h = crate::start_engine(
            Box::new(src),
            caps,
            crate::EngineConfig { remember_session: false, ..Default::default() },
        );
        let thread = h.thread.take();
        h.cmd_tx.send(Command::Playback(sdroxide_types::PlaybackCommand::Seek(0.5))).unwrap();
        h.cmd_tx
            .send(Command::SetSpectrumCfg(SpectrumConfig {
                fft_size: 8192,
                display_bins: 1024,
                rows_per_sec: 60,
                db_floor: -120.0,
                db_ceil: 0.0,
                viewport: Some((TONE - 4820.0, TONE + 4820.0)),
                fps: 60,
                avg_tc: 0.0,
            }))
            .unwrap();
        // Settle, then watch three seconds.
        let t0 = Instant::now();
        let mut widths = Vec::new();
        let mut rows = Vec::new();
        let mut last_seq = None;
        while t0.elapsed() < Duration::from_millis(4000) {
            if h.spectrum_out.update() {
                let f = h.spectrum_out.output_buffer();
                if t0.elapsed() > Duration::from_millis(1000) && last_seq != Some(f.seq) && !f.bins.is_empty() {
                    last_seq = Some(f.seq);
                    let peak = *f.bins.iter().max().unwrap();
                    let w = f.bins.iter().filter(|&&b| b as i32 >= peak as i32 - 40).count();
                    widths.push(w);
                    rows.push(f.rows.len() / f.bins.len().max(1));
                }
            }
            while h.event_rx.try_recv().is_ok() {}
            std::thread::sleep(Duration::from_millis(2));
        }
        drop(h.cmd_tx);
        if let Some(t) = thread {
            let _ = t.join();
        }
        let jumps = widths.windows(2).filter(|w| {
            let (a, b) = (w[0] as f64, w[1] as f64);
            a.max(b) > 1.5 * a.min(b).max(1.0)
        }).count();
        format!(
            "piece {piece}: {} frames, tone width min {} max {}, jumps over 1.5x {}, rows per frame {:?}, widths {:?}",
            widths.len(),
            widths.iter().min().unwrap_or(&0),
            widths.iter().max().unwrap_or(&0),
            jumps,
            &rows[..rows.len().min(30)],
            &widths[..widths.len().min(40)],
        )
    }

    /// The same on a real buffer, read only: PROBE_DIR, PROBE_START_MS, PROBE_DIAL_HZ.
    #[test]
    #[ignore]
    fn probe_real_buffer_per_piece() {
        let dir = std::path::PathBuf::from(std::env::var("PROBE_DIR").unwrap());
        let start_ms: i64 = std::env::var("PROBE_START_MS").unwrap().parse().unwrap();
        let dial: f64 = std::env::var("PROBE_DIAL_HZ").unwrap().parse().unwrap();
        for piece in [2500usize, 16384] {
            let mut src = TimeShiftSource::open(&dir, "probe".into(), 1).unwrap();
            src.piece = piece;
            let seek = (start_ms * 1000 - src.span.0) as f64 / 1e6 + 2.0;
            let caps = DeviceCaps {
                driver: "timeshift".into(),
                label: "probe".into(),
                rx_channels: 1,
                sample_rates: vec![src.rate],
                freq_ranges_rx: vec![(0.0, 6e9)],
                ..DeviceCaps::default()
            };
            let mut h = crate::start_engine(
                Box::new(src),
                caps,
                crate::EngineConfig { remember_session: false, ..Default::default() },
            );
            let thread = h.thread.take();
            h.cmd_tx.send(Command::Playback(sdroxide_types::PlaybackCommand::Seek(seek))).unwrap();
            h.cmd_tx
                .send(Command::SetSpectrumCfg(SpectrumConfig {
                    fft_size: 8192,
                    display_bins: 1024,
                    rows_per_sec: 60,
                    db_floor: -120.0,
                    db_ceil: 0.0,
                    viewport: Some((dial - 4820.0, dial + 4820.0)),
                    fps: 60,
                    avg_tc: 0.0,
                }))
                .unwrap();
            let t0 = Instant::now();
            let mut widths = Vec::new();
            let mut row_widths = Vec::new();
            let mut last_seq = None;
            while t0.elapsed() < Duration::from_millis(5000) {
                if h.spectrum_out.update() {
                    let f = h.spectrum_out.output_buffer();
                    if t0.elapsed() > Duration::from_millis(1500) && last_seq != Some(f.seq) && !f.bins.is_empty() {
                        last_seq = Some(f.seq);
                        let wid = |b: &[u8]| {
                            let peak = *b.iter().max().unwrap() as i32;
                            b.iter().filter(|&&x| x as i32 >= peak - 40).count()
                        };
                        widths.push(wid(&f.bins));
                        for r in f.rows.chunks_exact(f.bins.len()) {
                            row_widths.push(wid(r));
                        }
                    }
                }
                while h.event_rx.try_recv().is_ok() {}
                std::thread::sleep(Duration::from_millis(2));
            }
            drop(h.cmd_tx);
            if let Some(t) = thread {
                let _ = t.join();
            }
            let jumps = |v: &[usize]| {
                v.windows(2).filter(|w| (w[0] as f64).max(w[1] as f64) > 1.5 * (w[0] as f64).min(w[1] as f64).max(1.0)).count()
            };
            eprintln!(
                "PROBE real piece {piece}: {} frames, trace jumps {} ; {} rows, row jumps {} ; trace {:?} ; rows {:?}",
                widths.len(),
                jumps(&widths),
                row_widths.len(),
                jumps(&row_widths),
                &widths[..widths.len().min(40)],
                &row_widths[..row_widths.len().min(60)],
            );
        }
    }

    #[test]
    #[ignore]
    fn probe_spectrum_per_piece() {
        let dir = std::env::temp_dir().join(format!("sdroxide-ts-probe-{}", std::process::id()));
        record(&dir);
        for piece in [2500usize, 4096, 16384] {
            eprintln!("PROBE {}", probe(&dir, piece));
        }
        let _ = std::fs::remove_dir_all(&dir);
    }
}
