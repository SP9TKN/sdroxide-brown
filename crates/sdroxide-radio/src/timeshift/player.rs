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

use std::path::Path;
use std::time::{Duration, Instant};

use sdroxide_types::{Mode, PlaybackCommand, PlaybackStatus, RecordingStamp};

use super::cursor::{Cursor, Step};
use crate::source::{ControlUpdate, IqSource, Throttle};
use crate::{Complex32, RadioError, Result};

/// Where a fresh playback starts: this far behind the newest sample, so the
/// recorder's once-a-second writes do not leave it waiting at every step.
pub const LIVE_CUSHION_US: i64 = 3_000_000;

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
        };
        src.take_tunes(true);
        Ok(src)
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
        self.scratch.clear();
        match self.cur.read(buf.len(), &mut self.scratch) {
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
            }
            // Looping a buffer that keeps growing means nothing; stopping is
            // the engine's (it puts the radio's own interface back).
            _ => {}
        }
        Ok(())
    }
}
