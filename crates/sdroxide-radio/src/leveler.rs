//! One loudness for every correspondent.
//!
//! Stations reach a scanner 10-20 dB apart in how hard they drive their
//! microphones, and decoded digital voice comes out at the vocoder's level
//! rather than at either of them. This is a slow gain on the demodulated audio
//! that brings each over to the same loudness: quick to come down on a loud
//! one, slow to come up, and holding still through the pauses between words so
//! it does not lift the background into them.
//!
//! It works on audio the AF knob has already scaled and is told the knob, so
//! the knob keeps its meaning.

/// Where every over is brought to: RMS before the AF knob, about -20 dBFS.
const TARGET_RMS: f32 = 0.1;
/// Quieter than this (before the knob) is a pause, not speech: the gain holds.
const PAUSE_RMS: f32 = 0.004;
/// How much of an over's distance from the target is made up. All of it made
/// every over equally loud and dragged a quiet one's noise up with it, which
/// the operator heard as far too much.
const CORRECTION: f32 = 0.6;
/// At most +12 dB: a station further down than that is mostly noise.
const MAX_GAIN: f32 = 4.0;
/// At most -9 dB.
const MIN_GAIN: f32 = 0.35;
/// How fast the measured level follows a louder block...
const ATTACK_S: f32 = 0.2;
/// ...and a quieter one.
const RELEASE_S: f32 = 3.0;
/// A pause this long ends the over; the next one is measured afresh.
const OVER_GAP_S: f32 = 1.0;
/// Overs shorter than this are not reported.
const REPORT_MIN_S: f32 = 0.5;
/// No sample leaves louder than this.
const CEILING: f32 = 0.95;

/// What one finished over measured, for the log.
#[derive(Debug, Clone, Copy, PartialEq)]
pub(crate) struct Over {
    /// Its level before the knob, dBFS RMS.
    pub level_db: f32,
    /// The gain it was given, dB.
    pub gain_db: f32,
    pub seconds: f32,
}

#[derive(Debug, Clone)]
pub(crate) struct SpeechLeveler {
    /// The current over's level before the knob; `None` between overs.
    level: Option<f32>,
    gain: f32,
    quiet_s: f32,
    over_s: f32,
}

impl SpeechLeveler {
    pub(crate) fn new() -> Self {
        SpeechLeveler { level: None, gain: 1.0, quiet_s: 0.0, over_s: 0.0 }
    }

    pub(crate) fn reset(&mut self) {
        *self = Self::new();
    }

    /// Level one block in place. `right` is the other ear when there is one
    /// (empty otherwise) and gets the same gain. `knob` is the gain the AF knob
    /// already put into the audio, 0 when muted. Returns the over this block
    /// ended, if it was long enough to report.
    pub(crate) fn process(
        &mut self,
        left: &mut [f32],
        right: &mut [f32],
        knob: f32,
        rate: f64,
    ) -> Option<Over> {
        let n = left.len();
        if n == 0 || rate <= 0.0 {
            return None;
        }
        if knob <= 0.0 {
            // Muted: nothing heard and nothing to measure.
            self.reset();
            return None;
        }
        let dt = n as f32 / rate as f32;
        let rms = (left.iter().map(|s| s * s).sum::<f32>() / n as f32).sqrt() / knob;
        let mut ended = None;
        if rms < PAUSE_RMS {
            self.quiet_s += dt;
            if self.quiet_s >= OVER_GAP_S {
                ended = self.end_over();
            }
        } else {
            self.quiet_s = 0.0;
            self.over_s += dt;
            self.level = Some(match self.level {
                None => rms,
                Some(l) => {
                    let tau = if rms > l { ATTACK_S } else { RELEASE_S };
                    l + (rms - l) * (1.0 - (-dt / tau).exp())
                }
            });
        }
        let want = self.level.map_or(1.0, gain_for);
        // Never past the ceiling: the block's own peak caps its gain.
        let peak = left.iter().chain(right.iter()).fold(0.0f32, |m, s| m.max(s.abs()));
        let cap = if peak > 0.0 { CEILING / peak } else { MAX_GAIN };
        let to = want.min(cap);
        let from = self.gain.min(cap);
        // Ramped across the block, so a change of gain is not a click.
        let step = (to - from) / n as f32;
        for (i, s) in left.iter_mut().enumerate() {
            *s *= from + step * (i + 1) as f32;
        }
        if right.len() == n {
            for (i, s) in right.iter_mut().enumerate() {
                *s *= from + step * (i + 1) as f32;
            }
        }
        self.gain = to;
        ended
    }

    fn end_over(&mut self) -> Option<Over> {
        let level = self.level.take()?;
        let seconds = self.over_s;
        self.over_s = 0.0;
        (seconds >= REPORT_MIN_S).then(|| Over {
            level_db: 20.0 * level.log10(),
            gain_db: 20.0 * gain_for(level).log10(),
            seconds,
        })
    }
}

/// The gain an over at `level` (RMS before the knob) is given.
fn gain_for(level: f32) -> f32 {
    (TARGET_RMS / level).powf(CORRECTION).clamp(MIN_GAIN, MAX_GAIN)
}

#[cfg(test)]
mod tests {
    use super::*;

    const RATE: f64 = 16_000.0;

    fn tone(amp: f32, n: usize) -> Vec<f32> {
        (0..n).map(|i| amp * (i as f32 * 0.3).sin()).collect()
    }

    fn rms(x: &[f32]) -> f32 {
        (x.iter().map(|s| s * s).sum::<f32>() / x.len() as f32).sqrt()
    }

    /// `blocks` of 20 ms of a station at `amp` before the knob; the last block's RMS.
    fn run(l: &mut SpeechLeveler, amp: f32, knob: f32, blocks: usize) -> f32 {
        let mut last = 0.0;
        for _ in 0..blocks {
            let mut b = tone(amp * knob, 320);
            l.process(&mut b, &mut [], knob, RATE);
            last = rms(&b);
        }
        last
    }

    #[test]
    fn quiet_and_loud_stations_come_closer() {
        let (quiet_in, loud_in) = (0.02, 0.5);
        let quiet = run(&mut SpeechLeveler::new(), quiet_in, 1.0, 100);
        let loud = run(&mut SpeechLeveler::new(), loud_in, 1.0, 100);
        let before = 20.0 * (loud_in / quiet_in).log10();
        let after = 20.0 * (loud / quiet).log10();
        assert!((after - before * (1.0 - CORRECTION)).abs() < 1.0, "{before} dB became {after} dB");
    }

    #[test]
    fn the_knob_keeps_its_meaning() {
        let full = run(&mut SpeechLeveler::new(), 0.05, 1.0, 100);
        let quarter = run(&mut SpeechLeveler::new(), 0.05, 0.25, 100);
        assert!((quarter / full - 0.25).abs() < 0.01, "{quarter} against {full}");
    }

    #[test]
    fn silence_is_not_lifted_and_a_pause_ends_the_over() {
        let mut l = SpeechLeveler::new();
        run(&mut l, 0.02, 1.0, 100);
        let mut ended = None;
        for _ in 0..60 {
            let mut z = vec![0.0f32; 320];
            if let Some(o) = l.process(&mut z, &mut [], 1.0, RATE) {
                ended = Some(o);
            }
            assert!(z.iter().all(|s| *s == 0.0));
        }
        let over = ended.expect("a pause of a second ends the over");
        assert!(over.gain_db > 6.0, "{over:?}");
        assert!((over.seconds - 2.0).abs() < 0.05, "{over:?}");
    }

    #[test]
    fn nothing_leaves_above_the_ceiling() {
        let mut l = SpeechLeveler::new();
        for _ in 0..200 {
            let mut b = tone(0.01, 320);
            b[100] = 0.9;
            l.process(&mut b, &mut [], 1.0, RATE);
            assert!(b.iter().all(|s| s.abs() <= CEILING + 1e-6));
        }
    }

    #[test]
    fn muting_forgets_the_over() {
        let mut l = SpeechLeveler::new();
        run(&mut l, 0.02, 1.0, 50);
        let mut b = tone(0.0, 320);
        assert_eq!(l.process(&mut b, &mut [], 0.0, RATE), None);
        assert!(l.level.is_none() && l.gain == 1.0);
    }
}
