//! Squelch tail elimination for the modes that keep a carrier on the air.
//!
//! The ordinary squelch judges by the meter, a one-pole stepped once a block, so
//! it falls about a decibel and a half per block. A front end running slowly hands
//! over a block every thirty milliseconds or so, which leaves a station twenty
//! decibels over the squelch holding the gate open for some four hundred
//! milliseconds after it has let go of the key, with nothing in the channel for a
//! discriminator to play but noise at full scale.
//!
//! So this looks at the channel's power every few milliseconds instead, and runs
//! the audio a little behind the looks: by the time the end of the carrier reaches
//! the speaker the gate has already shut, and nothing of the tail gets out. Opening
//! still takes the meter's word as well, so the squelch setting means what it
//! always meant.

/// One look at the channel's power. Long enough to see through the moments an
/// over-deviating voice leaves the filter, short enough to notice a carrier going.
const LOOK_SECS: f64 = 0.0025;
/// Looks in a row under the floor before the carrier counts as gone.
const LOOKS_TO_SHUT: u32 = 4;
/// How far the audio runs behind the looks: up to five looks to notice, the first
/// of them still averaging high, then the fade, and some left over for a carrier
/// that takes its time to die.
const DELAY_SECS: f64 = 0.025;
/// Looks in a row at the squelch level before the gate may open again. Slightly
/// longer than [`DELAY_SECS`], so the audio let through has the carrier in it
/// rather than the noise ahead of it.
const LOOKS_TO_OPEN: u32 = 11;
/// How far under the meter a carrier has to fall to count as gone. A station far
/// over the squelch is gone as soon as it is under the squelch; one sitting right
/// on it wanders across it all the time, and must not be chopped for that.
const DROP_DB: f32 = 6.0;
/// How far under the squelch a look still counts as the carrier being there. The
/// meter is the steadier of the two, so this keeps the looks from delaying a signal
/// the meter has already let through.
const OPEN_MARGIN_DB: f32 = 1.0;
/// Time constants of the gate's fades: the ordinary squelch's on the way up, and
/// short on the way down, because the noise is on its way.
const OPEN_TAU_SECS: f64 = 0.01;
const SHUT_TAU_SECS: f64 = 0.002;

/// What the squelch says about this block.
#[derive(Debug, Clone, Copy)]
pub(crate) struct TailLevels {
    /// Whether the ordinary squelch would have the gate open.
    pub(crate) open: bool,
    pub(crate) squelch_db: f32,
    pub(crate) meter_db: f32,
}

pub(crate) struct TailGate {
    rate: f64,
    look_len: usize,
    open_speed: f32,
    shut_speed: f32,
    sum: f32,
    in_look: usize,
    low_looks: u32,
    high_looks: u32,
    carrier: bool,
    delay: Vec<f32>,
    at: usize,
}

fn db_to_power(db: f32) -> f32 {
    10f32.powf(db / 10.0)
}

impl TailGate {
    pub(crate) fn new() -> Self {
        TailGate {
            rate: 0.0,
            look_len: 1,
            open_speed: 1.0,
            shut_speed: 1.0,
            sum: 0.0,
            in_look: 0,
            low_looks: 0,
            high_looks: 0,
            carrier: false,
            delay: vec![0.0],
            at: 0,
        }
    }

    fn set_rate(&mut self, rate: f64) {
        if rate == self.rate {
            return;
        }
        self.rate = rate;
        self.look_len = ((rate * LOOK_SECS).round() as usize).max(1);
        self.open_speed = (1.0 / (rate * OPEN_TAU_SECS)).min(1.0) as f32;
        self.shut_speed = (1.0 / (rate * SHUT_TAU_SECS)).min(1.0) as f32;
        self.sum = 0.0;
        self.in_look = 0;
        self.low_looks = 0;
        self.high_looks = 0;
        self.delay = vec![0.0; ((rate * DELAY_SECS).round() as usize).max(1)];
        self.at = 0;
    }

    fn look(&mut self, mean: f32, shut_at: f32, open_at: f32) {
        self.high_looks = if mean >= open_at { self.high_looks.saturating_add(1) } else { 0 };
        self.low_looks = if mean < shut_at { self.low_looks.saturating_add(1) } else { 0 };
        if self.low_looks >= LOOKS_TO_SHUT {
            self.carrier = false;
        } else if self.high_looks >= LOOKS_TO_OPEN {
            self.carrier = true;
        }
    }

    /// Gate one block of audio in place, delayed, against the power of the
    /// post-filter samples it was made from. `gain` is the chain's squelch gain,
    /// so that a mode change hands over from one gate to the other without a jump.
    pub(crate) fn process(
        &mut self,
        audio: &mut [f32],
        power: impl Iterator<Item = f32>,
        rate: f64,
        levels: TailLevels,
        gain: &mut f32,
    ) {
        self.set_rate(rate);
        let open_at = db_to_power(levels.squelch_db - OPEN_MARGIN_DB);
        let shut_at = db_to_power(levels.squelch_db.min(levels.meter_db - DROP_DB));
        // With the squelch shut the next opening has to earn its looks, or a burst
        // on a quiet channel would open the gate on the noise in the delay line.
        if !levels.open {
            self.carrier = false;
        }
        for (s, p) in audio.iter_mut().zip(power) {
            self.sum += p;
            self.in_look += 1;
            if self.in_look == self.look_len {
                let mean = self.sum / self.in_look as f32;
                self.look(mean, shut_at, open_at);
                self.sum = 0.0;
                self.in_look = 0;
            }
            let delayed = std::mem::replace(&mut self.delay[self.at], *s);
            self.at = (self.at + 1) % self.delay.len();
            let (target, speed) = if levels.open && self.carrier {
                (1.0, self.open_speed)
            } else {
                (0.0, self.shut_speed)
            };
            *gain += (target - *gain) * speed;
            *s = delayed * *gain;
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const RATE: f64 = 51_200.0;
    /// About what an RTL-SDR at 0.25 Msps hands over at a time.
    const BLOCK: usize = 1680;
    const SQUELCH_DB: f32 = -40.0;
    const NOISE_DB: f32 = -50.0;
    /// As heard: nothing a listener could make out over a quiet room.
    const SILENT: f32 = 0.01;

    fn secs(s: f64) -> usize {
        (s * RATE) as usize
    }

    fn delay() -> usize {
        (RATE * DELAY_SECS).round() as usize
    }

    struct Rng(u64);

    impl Rng {
        fn uniform(&mut self) -> f32 {
            self.0 ^= self.0 << 13;
            self.0 ^= self.0 >> 7;
            self.0 ^= self.0 << 17;
            ((self.0 >> 40) as f32 + 1.0) / 16_777_218.0
        }

        fn gauss(&mut self) -> f32 {
            let (a, b) = (self.uniform(), self.uniform());
            (-2.0 * a.ln()).sqrt() * (std::f32::consts::TAU * b).cos()
        }
    }

    /// Channel power sample by sample: a carrier (of the power given for each
    /// sample, zero for none) in noise. Each draw of the noise is held for five
    /// samples, about what a 10 kHz filter does to it at this rate.
    fn channel(rng: &mut Rng, len: usize, noise_db: f32, carrier: impl Fn(usize) -> f32) -> Vec<f32> {
        let scale = (db_to_power(noise_db) / 2.0).sqrt();
        let (mut i, mut q) = (0.0, 0.0);
        (0..len)
            .map(|n| {
                if n % 5 == 0 {
                    i = rng.gauss() * scale;
                    q = rng.gauss() * scale;
                }
                let a = carrier(n).sqrt();
                (a + i) * (a + i) + q * q
            })
            .collect()
    }

    /// A tone while a station is there, and the discriminator's full-scale noise
    /// when not.
    fn sound(rng: &mut Rng, len: usize, on: impl Fn(usize) -> bool) -> Vec<f32> {
        (0..len)
            .map(|n| {
                if on(n) {
                    0.3 * (std::f32::consts::TAU * 1000.0 * n as f32 / RATE as f32).sin()
                } else {
                    2.0 * rng.uniform() - 1.0
                }
            })
            .collect()
    }

    struct Rx {
        gate: TailGate,
        gain: f32,
        meter: f32,
    }

    impl Rx {
        fn new() -> Self {
            Rx { gate: TailGate::new(), gain: 1.0, meter: 0.0 }
        }

        /// The receive chain's part in this, block by block as the engine runs it,
        /// including the meter it takes the squelch's word from.
        fn run(&mut self, audio: &mut [f32], power: &[f32], squelch_db: f32) {
            for (a, p) in audio.chunks_mut(BLOCK).zip(power.chunks(BLOCK)) {
                let mean = p.iter().sum::<f32>() / p.len() as f32;
                self.meter += 0.3 * (mean - self.meter);
                let meter_db = 10.0 * (self.meter + 1e-20).log10();
                let levels = TailLevels { open: meter_db >= squelch_db, squelch_db, meter_db };
                self.gate.process(a, p.iter().copied(), RATE, levels, &mut self.gain);
            }
        }
    }

    fn loudest(audio: &[f32]) -> f32 {
        audio.iter().fold(0.0, |m, s| m.max(s.abs()))
    }

    /// Worst difference from the input over `range` of the output, allowing for
    /// the delay.
    fn worst_error(out: &[f32], input: &[f32], range: std::ops::Range<usize>) -> f32 {
        range.map(|n| (out[n] - input[n - delay()]).abs()).fold(0.0, f32::max)
    }

    #[test]
    fn the_tail_never_reaches_the_speaker() {
        for (carrier_db, noise_db) in [
            (-10.0, NOISE_DB),
            (-20.0, NOISE_DB),
            (-30.0, NOISE_DB),
            (-37.0, NOISE_DB),
            (-10.0, -44.0),
            (-20.0, -44.0),
            (-37.0, -44.0),
        ] {
            let mut rng = Rng(0x1234_5678_9abc);
            let (start, end, len) = (secs(0.5), secs(1.5), secs(3.0));
            let on = |n: usize| (start..end).contains(&n);
            let power = channel(&mut rng, len, noise_db, |n| {
                if on(n) { db_to_power(carrier_db) } else { 0.0 }
            });
            let input = sound(&mut rng, len, on);
            let mut out = input.clone();
            Rx::new().run(&mut out, &power, SQUELCH_DB);

            let d = delay();
            assert!(loudest(&out[secs(0.1)..start + d]) < SILENT, "noise ahead of {carrier_db} dB");
            let held = worst_error(&out, &input, start + secs(0.15)..end + secs(0.005));
            assert!(held < 0.01, "the over at {carrier_db} dB was chopped: {held}");
            let tail = loudest(&out[end + d..]);
            assert!(tail < SILENT, "tail of {carrier_db} dB over {noise_db} dB: {tail}");
        }
    }

    #[test]
    fn a_weak_steady_carrier_is_not_chopped() {
        let mut rng = Rng(0x9e37_79b9_7f4a);
        let len = secs(20.0);
        let power = channel(&mut rng, len, -48.0, |_| db_to_power(-39.0));
        let input = sound(&mut rng, len, |_| true);
        let mut out = input.clone();
        Rx::new().run(&mut out, &power, SQUELCH_DB);
        assert!(worst_error(&out, &input, secs(0.3)..len) < 0.02);
    }

    /// A loud voice swings an over-deviating station out of a narrow filter and
    /// back at the rate of the voice.
    #[test]
    fn voice_peaks_that_leave_the_filter_do_not_chop() {
        let mut rng = Rng(0xdead_beef_1234);
        let len = secs(5.0);
        let power = channel(&mut rng, len, NOISE_DB, |n| {
            db_to_power(if n % 171 < 82 { -47.0 } else { -32.0 })
        });
        let input = sound(&mut rng, len, |_| true);
        let mut out = input.clone();
        Rx::new().run(&mut out, &power, SQUELCH_DB);
        assert!(worst_error(&out, &input, secs(0.3)..len) < 0.02);
    }

    /// A retune's glitch lifts the meter for a good while. It must not get a word in.
    #[test]
    fn a_burst_too_short_to_be_a_station_stays_shut() {
        let mut rng = Rng(0xfeed_face_5678);
        let (start, len) = (secs(1.0), secs(2.0));
        let power = channel(&mut rng, len, NOISE_DB, |n| {
            if (start..start + secs(0.015)).contains(&n) { db_to_power(-20.0) } else { 0.0 }
        });
        let input = sound(&mut rng, len, |_| false);
        let mut out = input.clone();
        Rx::new().run(&mut out, &power, SQUELCH_DB);
        assert!(loudest(&out[secs(0.1)..]) < SILENT);
    }

    #[test]
    fn a_dropout_shuts_and_the_station_comes_back() {
        let mut rng = Rng(0x0123_4567_89ab);
        let (gone, back, len) = (secs(1.0), secs(1.1), secs(2.0));
        let on = |n: usize| !(gone..back).contains(&n);
        let power = channel(&mut rng, len, NOISE_DB, |n| {
            if on(n) { db_to_power(-20.0) } else { 0.0 }
        });
        let input = sound(&mut rng, len, on);
        let mut out = input.clone();
        Rx::new().run(&mut out, &power, SQUELCH_DB);
        let d = delay();
        assert!(loudest(&out[gone + d..back + d]) < SILENT);
        assert!(worst_error(&out, &input, back + d + secs(0.04)..len) < 0.01);
    }

    #[test]
    fn a_squelch_left_open_plays_everything() {
        let mut rng = Rng(0x7777_1234_abcd);
        let len = secs(2.0);
        let power = channel(&mut rng, len, NOISE_DB, |_| 0.0);
        let input = sound(&mut rng, len, |_| false);
        let mut out = input.clone();
        Rx::new().run(&mut out, &power, -150.0);
        assert!(worst_error(&out, &input, secs(0.3)..len) < 0.01);
    }

    /// The scan holds the squelch shut with an infinite level until it has decided.
    #[test]
    fn a_scan_stop_opens_on_a_station_already_there() {
        let mut rng = Rng(0x3141_5926_5358);
        let len = secs(2.0);
        let power = channel(&mut rng, len, NOISE_DB, |_| db_to_power(-30.0));
        let input = sound(&mut rng, len, |_| true);
        let mut out = input.clone();
        let mut rx = Rx::new();
        let split = BLOCK * 30;
        let (a, b) = out.split_at_mut(split);
        let (pa, pb) = power.split_at(split);
        rx.run(a, pa, f32::INFINITY);
        rx.run(b, pb, SQUELCH_DB);
        assert!(loudest(&out[secs(0.1)..split]) < SILENT);
        assert!(worst_error(&out, &input, split + secs(0.08)..len) < 0.01);
    }
}
