//! Quieter gaps between words, on airband AM.
//!
//! Airband transmissions recorded on 2026-11-03 sat only 15-19 dB over the gaps between their
//! words in Oxide, against 22 dB raw: what a cockpit puts into the microphone (engine,
//! propeller, wind) stays on the carrier while nobody speaks, and the noise reduction leaves
//! some of it. This is a downward expander behind the noise reduction: it follows the level of
//! the speech in the current transmission, and whatever falls below it by more than
//! `BELOW_DB` is turned down 3:1, by at most `MAX_CUT_DB`. The gain opens in a few
//! milliseconds so no syllable loses its start, and closes within a gap between words, which
//! is often only 100-300 ms.
//!
//! Tried offline on 180 of those recordings: the gaps went about 5 dB further down, loud
//! speech by 0.1 dB, the quiet parts of speech by about 1 dB. The level is an RMS over 10 ms,
//! not a peak follower: the noise in a gap has sharp peaks, and a peak follower took the gap
//! for speech and left it alone.

/// A gap is anything this far below the recent speech level.
const BELOW_DB: f32 = 10.0;
/// How hard below that: the gain falls twice as fast as the level (3:1)...
const RATIO: f32 = 3.0;
/// ...to this much at most.
const MAX_CUT_DB: f32 = 12.0;
/// The level follower: RMS over about this long.
const LEVEL_S: f32 = 0.010;
/// How long the speech level of a transmission is remembered.
const SPEECH_DECAY_S: f32 = 1.5;
/// The gain itself: open at once, close within a gap.
const OPEN_S: f32 = 0.003;
const CLOSE_S: f32 = 0.040;

#[derive(Debug, Clone)]
pub(crate) struct GapGate {
    rate: f64,
    power: f32,
    speech: f32,
    gain: f32,
}

fn coeff(seconds: f32, rate: f64) -> f32 {
    (-1.0 / (seconds * rate as f32)).exp()
}

impl GapGate {
    pub(crate) fn new() -> Self {
        GapGate { rate: 48_000.0, power: 0.0, speech: 0.0, gain: 1.0 }
    }

    pub(crate) fn reset(&mut self) {
        self.power = 0.0;
        self.speech = 0.0;
        self.gain = 1.0;
    }

    pub(crate) fn set_rate(&mut self, rate: f64) {
        if rate != self.rate {
            self.rate = rate;
            self.reset();
        }
    }

    pub(crate) fn process(&mut self, audio: &mut [f32]) {
        let lv = coeff(LEVEL_S, self.rate);
        let decay = coeff(SPEECH_DECAY_S, self.rate);
        let (open, close) = (coeff(OPEN_S, self.rate), coeff(CLOSE_S, self.rate));
        let below = 10f32.powf(-BELOW_DB / 20.0);
        let floor = 10f32.powf(-MAX_CUT_DB / 20.0);
        for s in audio.iter_mut() {
            self.power = *s * *s + lv * (self.power - *s * *s);
            let level = self.power.max(0.0).sqrt();
            // The speech level: up with the speech at once, down slowly between overs.
            self.speech = if level > self.speech { level } else { self.speech * decay };
            let threshold = self.speech * below;
            let want = if level >= threshold || threshold <= 0.0 {
                1.0
            } else {
                (level / threshold).powf(RATIO - 1.0).max(floor)
            };
            let k = if want > self.gain { open } else { close };
            self.gain = want + k * (self.gain - want);
            *s *= self.gain;
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn rms(x: &[f32]) -> f32 {
        (x.iter().map(|v| v * v).sum::<f32>() / x.len() as f32).sqrt()
    }

    #[test]
    fn speech_passes_and_the_gap_after_it_is_turned_down() {
        let mut g = GapGate::new();
        let fs = 48_000usize;
        let mut x: Vec<f32> = (0..fs).map(|i| 0.3 * (i as f32 * 0.05).sin()).collect();
        x.extend((0..fs).map(|i| 0.01 * (i as f32 * 0.31).sin()));
        let before_speech = rms(&x[fs / 2..fs]);
        let before_gap = rms(&x[fs + fs / 2..]);
        g.process(&mut x);
        let speech_db = 20.0 * (rms(&x[fs / 2..fs]) / before_speech).log10();
        let gap_db = 20.0 * (rms(&x[fs + fs / 2..]) / before_gap).log10();
        assert!(speech_db > -0.5, "speech changed by {speech_db} dB");
        assert!(gap_db < -10.0, "gap only {gap_db} dB down");
    }
}
