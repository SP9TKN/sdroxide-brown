//! The raw I/Q ring buffer ("time shift"): what a receiver keeps of its own
//! signal, where, for how long, and what the recorder reports back.
//!
//! A receiver with the buffer on writes every sample it hands the engine —
//! exactly the bytes the front end delivered, compressed without loss — into
//! one file per minute, together with every retune (centre, dial, mode, the
//! memory channel the scanner stood on) and every opening and closing of the
//! squelch. A second radio tab whose interface is "I/Q buffer playback" then
//! plays any moment of it back as though it were the air: waterfall, demodulator
//! and decoders all run again, and the dial follows the scanner the way it moved
//! then.
//!
//! Serde-only, like the rest of this crate.

use serde::{Deserialize, Serialize};

/// What the recorder keeps.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum TimeShiftMode {
    /// Every sample, around the clock.
    #[default]
    Continuous,
    /// Only while the squelch is open, plus a few seconds before it opened
    /// (kept in memory) and after it closed.
    Squelch,
}

/// One receiver's buffer settings (`timeshift.json`, per radio).
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(default)]
pub struct TimeShiftConfig {
    pub enabled: bool,
    /// The folder the buffer lives in; empty is the default
    /// (`<recordings>/iq-buffer`). Each radio writes into `radio<N>` under it.
    pub dir: String,
    /// How much is kept, in hours: 12 to 96 in steps of 12 (see [`Self::hours`]).
    pub hours: u16,
    pub mode: TimeShiftMode,
    /// Leave the digital transmissions in which the decoder heard no speech
    /// (data and control bursts) off the buffer's list and timeline. They are
    /// still recorded, and marked so: turned off, they show again.
    pub hide_voiceless: bool,
    /// Leave the analog (FM, AM) transmissions in which the speech detector
    /// heard no voice (a carrier, a kerchunk, noise, a tone, a data burst) off
    /// the buffer's list and timeline. Still recorded, and marked so.
    pub hide_quiet: bool,
}

impl Default for TimeShiftConfig {
    fn default() -> Self {
        TimeShiftConfig {
            enabled: false,
            dir: String::new(),
            hours: 24,
            mode: TimeShiftMode::Continuous,
            hide_voiceless: false,
            hide_quiet: false,
        }
    }
}

impl TimeShiftConfig {
    /// The step the retention is chosen in.
    pub const HOURS_STEP: u16 = 12;
    /// The longest retention offered.
    pub const HOURS_MAX: u16 = 96;

    /// The choices, shortest first.
    pub fn hour_choices() -> impl Iterator<Item = u16> {
        (1..=Self::HOURS_MAX / Self::HOURS_STEP).map(|k| k * Self::HOURS_STEP)
    }

    /// The retention actually used: the stored value put on the 12-hour grid
    /// and between 12 and 96, so a hand-edited file cannot ask for a week.
    pub fn hours(&self) -> u16 {
        let step = Self::HOURS_STEP;
        let h = self.hours.clamp(step, Self::HOURS_MAX);
        ((h + step / 2) / step * step).clamp(step, Self::HOURS_MAX)
    }
}

/// The playback interface's own setting (`radio.json`, inside
/// [`crate::RadioConfig`]): whose buffer it plays.
#[derive(Debug, Clone, PartialEq, Eq, Default, Serialize, Deserialize)]
#[serde(default)]
pub struct TimeShiftPlayConfig {
    /// The radio (as this station numbers them) whose buffer is played.
    pub source_radio: u32,
}

/// What the recorder reports, for the settings page.
#[derive(Debug, Clone, PartialEq, Default, Serialize, Deserialize)]
#[serde(default)]
pub struct TimeShiftState {
    /// The settings the engine is running on.
    pub config: TimeShiftConfig,
    /// The folder actually written, resolved.
    pub path: String,
    /// The recorder is up (the buffer is on and this is an I/Q receiver).
    pub running: bool,
    /// Samples are going to disk right now — always while running in
    /// [`TimeShiftMode::Continuous`], during a transmission in
    /// [`TimeShiftMode::Squelch`].
    pub writing: bool,
    /// What the buffer holds on disk, in bytes.
    pub bytes: u64,
    /// The oldest and newest minute held, Unix seconds UTC; 0 when empty.
    pub oldest_unix: i64,
    pub newest_unix: i64,
    /// Compressed size over raw size for what was written lately, 0..1; 0
    /// before anything was.
    pub ratio: f32,
    /// Blocks the engine could not hand over because the disk fell behind.
    pub dropped: u64,
    /// Why it is not recording, or what last went wrong.
    pub error: Option<String>,
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn retention_stays_on_the_twelve_hour_grid() {
        let at = |h| TimeShiftConfig { hours: h, ..Default::default() }.hours();
        assert_eq!(at(0), 12);
        assert_eq!(at(12), 12);
        assert_eq!(at(17), 12);
        assert_eq!(at(18), 24);
        assert_eq!(at(96), 96);
        assert_eq!(at(500), 96);
        assert_eq!(TimeShiftConfig::hour_choices().collect::<Vec<_>>(), [12, 24, 36, 48, 60, 72, 84, 96]);
    }
}
