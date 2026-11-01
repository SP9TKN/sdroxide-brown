//! How decoded speech is paced out to the speaker.

use std::collections::VecDeque;

/// The rate decoded speech moves at.
const RATE: usize = 48_000;
/// Speech queued before playing starts. A DMR slot delivers three vocoder frames at a
/// time, so the queue has to ride over the gap between bursts.
const PREFILL: usize = RATE * 120 / 1000;
/// More than this behind means the clocks have parted company; the oldest goes.
const MAX_QUEUED: usize = RATE;

/// Holds an FM channel's analog audio back for as long as proving a digital signal takes,
/// so that the proof arrives before the buzz does. Nothing is ever lost from plain FM: it
/// only comes a moment later.
#[derive(Debug, Default)]
pub(crate) struct AnalogDelay {
    line: VecDeque<f32>,
}

impl AnalogDelay {
    /// Replace `block` with what went in `delay` samples ago, silence until there is some.
    pub(crate) fn process(&mut self, block: &mut [f32], delay: usize) {
        for s in block {
            self.line.push_back(*s);
            *s = if self.line.len() > delay { self.line.pop_front().unwrap_or(0.0) } else { 0.0 };
        }
    }

    /// The signal proved digital: what is still held back is its buzz, and it goes unheard.
    pub(crate) fn clear(&mut self) {
        self.line.clear();
    }
}

/// Decoded speech on its way to the speaker, one queue per voice channel.
#[derive(Debug, Default)]
pub(crate) struct VoiceFifo {
    a: VecDeque<i16>,
    b: VecDeque<i16>,
    playing: bool,
}

impl VoiceFifo {
    pub(crate) fn push(&mut self, a: &[i16], b: &[i16]) {
        self.a.extend(a);
        self.b.extend(b);
        for q in [&mut self.a, &mut self.b] {
            let over = q.len().saturating_sub(MAX_QUEUED);
            q.drain(..over);
        }
    }

    pub(crate) fn clear(&mut self) {
        self.a.clear();
        self.b.clear();
        self.playing = false;
    }

    /// Append exactly `n` samples: speech when there is some to play, silence when not,
    /// so the output stays paced either way.
    pub(crate) fn pop(&mut self, n: usize, out: &mut Vec<f32>) {
        if !self.playing && self.a.len().max(self.b.len()) >= PREFILL {
            self.playing = true;
        }
        for _ in 0..n {
            if !self.playing {
                out.push(0.0);
                continue;
            }
            let (x, y) = (self.a.pop_front(), self.b.pop_front());
            if x.is_none() && y.is_none() {
                self.playing = false;
                out.push(0.0);
                continue;
            }
            let mixed = x.unwrap_or(0) as i32 + y.unwrap_or(0) as i32;
            out.push(mixed.clamp(-32767, 32767) as f32 / 32768.0);
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn analog_comes_late_and_whole() {
        let mut d = AnalogDelay::default();
        let mut a = [1.0, 2.0, 3.0];
        d.process(&mut a, 2);
        assert_eq!(a, [0.0, 0.0, 1.0]);
        let mut b = [4.0, 5.0];
        d.process(&mut b, 2);
        assert_eq!(b, [2.0, 3.0]);
    }

    #[test]
    fn a_proved_signal_drops_what_was_held() {
        let mut d = AnalogDelay::default();
        let mut buzz = [9.0; 4];
        d.process(&mut buzz, 4);
        d.clear();
        let mut next = [1.0; 4];
        d.process(&mut next, 4);
        assert_eq!(next, [0.0; 4]);
    }

    #[test]
    fn output_is_silent_until_prefilled_and_always_the_length_asked() {
        let mut f = VoiceFifo::default();
        f.push(&vec![1000; PREFILL - 1], &[]);
        let mut out = Vec::new();
        f.pop(100, &mut out);
        assert_eq!(out.len(), 100);
        assert!(out.iter().all(|s| *s == 0.0));
        f.push(&[1000], &[]);
        out.clear();
        f.pop(PREFILL + 50, &mut out);
        assert_eq!(out.len(), PREFILL + 50);
        assert!(out[..PREFILL].iter().all(|s| *s > 0.0));
        assert!(out[PREFILL..].iter().all(|s| *s == 0.0));
    }

    #[test]
    fn two_voice_channels_are_mixed_and_one_is_enough() {
        let mut f = VoiceFifo::default();
        f.push(&vec![1000; PREFILL], &vec![2000; PREFILL / 2]);
        let mut out = Vec::new();
        f.pop(PREFILL, &mut out);
        assert_eq!(out[0], 3000.0 / 32768.0);
        assert_eq!(out[PREFILL - 1], 1000.0 / 32768.0);
    }

    #[test]
    fn falling_behind_drops_the_oldest() {
        let mut f = VoiceFifo::default();
        f.push(&vec![1; MAX_QUEUED], &[]);
        f.push(&vec![2; 10], &[]);
        assert_eq!(f.a.len(), MAX_QUEUED);
        assert_eq!(*f.a.back().unwrap(), 2);
        f.clear();
        assert!(f.a.is_empty() && !f.playing);
    }
}
