//! A dongle that has gone deaf without saying so.
//!
//! SP9TKN, 2026-11-25: the 2 m RTL-SDR heard its last transmission at 14:56:40
//! local and then nothing at all for two and a half hours, until the operator
//! reset the USB hub. The stream kept coming, no USB error, no warning in the
//! log — so the reopen that a refused control write now triggers (2026-11-20)
//! had nothing to react to. The same thing on 11-19 lasted half an hour.
//!
//! Two independent signs, either of which reopens the dongle:
//!
//! - **Silence.** The squelch has not opened for far longer than this band is
//!   ever quiet: half an hour while scanning (the longest natural gap on the
//!   2 m scanner over nine days was 26 minutes, at night), an hour and a half
//!   parked on one channel. A reopen costs a second of audio, so the price of
//!   a band that really is that quiet is small — and it backs off, doubling up
//!   to four hours, until something is heard again.
//! - **The front end's own noise collapsing** — reported, and only *logged*.
//!   The raw samples' power, learned per gain setting, falling 12 dB under
//!   what it was for a full minute. On the 2 m scanner this fired 17 times in
//!   the night of 25/26.11 with nothing wrong: strong signals inside the
//!   dongle's 250 kHz lift the baseline, and ordinary quiet then reads as a
//!   collapse. The engine writes it to the log and leaves the dongle alone; the
//!   silence rule is the one that reopens.

use std::time::{Duration, Instant};

use crate::Complex32;

/// Silence that reopens a scanning radio.
pub(crate) const SILENCE_SCANNING: Duration = Duration::from_secs(30 * 60);
/// Silence that reopens a radio parked on one channel.
pub(crate) const SILENCE_PARKED: Duration = Duration::from_secs(90 * 60);
/// The longest the silence limit backs off to.
pub(crate) const SILENCE_MAX: Duration = Duration::from_secs(4 * 3600);
/// Seconds of raw power learned before a collapse can be judged.
const LEARN_SECS: u32 = 120;
/// The baseline's memory for healthy seconds, in seconds.
const BASELINE_TAU_SECS: f64 = 300.0;
/// A collapse: raw power this far under the baseline (12 dB).
const COLLAPSE_RATIO: f64 = 1.0 / 16.0;
/// For this long without a break.
pub(crate) const COLLAPSE_FOR: Duration = Duration::from_secs(60);

#[derive(Debug, Clone, PartialEq)]
pub(crate) enum Deaf {
    /// No squelch opening for this long.
    Silent(Duration),
    /// Raw power at this many dB under its baseline for [`COLLAPSE_FOR`].
    Collapsed { power_dbfs: f64, baseline_dbfs: f64 },
}

pub(crate) struct DeafWatch {
    sum_sq: f64,
    n: u64,
    second_from: Option<Instant>,
    /// The last whole second's mean raw power.
    last_power: Option<f64>,
    baseline: Option<f64>,
    learned: u32,
    gain: Option<f32>,
    low_since: Option<Instant>,
    last_heard: Instant,
    /// Backoff on top of the band's own limit, after reopens that found nothing.
    backoff: u32,
}

fn dbfs(p: f64) -> f64 {
    if p > 0.0 { 10.0 * p.log10() } else { f64::NEG_INFINITY }
}

impl DeafWatch {
    pub(crate) fn new(now: Instant) -> Self {
        DeafWatch {
            sum_sq: 0.0,
            n: 0,
            second_from: None,
            last_power: None,
            baseline: None,
            learned: 0,
            gain: None,
            low_since: None,
            last_heard: now,
            backoff: 0,
        }
    }

    /// One raw block, before the blanker and any decimation.
    pub(crate) fn observe(&mut self, iq: &[Complex32]) {
        for z in iq {
            self.sum_sq += (z.re * z.re + z.im * z.im) as f64;
        }
        self.n += iq.len() as u64;
    }

    /// The squelch is open: the radio hears.
    pub(crate) fn heard(&mut self, now: Instant) {
        self.last_heard = now;
        self.backoff = 0;
    }

    fn silence_limit(&self, scanning: bool) -> Duration {
        let base = if scanning { SILENCE_SCANNING } else { SILENCE_PARKED };
        (base * 2u32.saturating_pow(self.backoff)).min(SILENCE_MAX)
    }

    /// Start learning again: a reopened dongle, or a gain change.
    fn relearn(&mut self) {
        self.baseline = None;
        self.learned = 0;
        self.low_since = None;
    }

    /// Called about once a second. `gain` is the front end's gain now.
    pub(crate) fn tick(&mut self, now: Instant, gain: Option<f32>, scanning: bool) -> Option<Deaf> {
        let gain_moved = match (gain, self.gain) {
            (Some(a), Some(b)) => (a - b).abs() >= 0.5,
            (a, b) => a.is_some() != b.is_some(),
        };
        if gain_moved {
            self.gain = gain;
            self.relearn();
        }
        let from = *self.second_from.get_or_insert(now);
        if now.saturating_duration_since(from) >= Duration::from_secs(1) && self.n > 0 {
            let p = self.sum_sq / self.n as f64;
            self.sum_sq = 0.0;
            self.n = 0;
            self.second_from = Some(now);
            self.last_power = Some(p);
            self.judge_power(now, p);
        }
        if let Some(since) = self.low_since
            && now.saturating_duration_since(since) >= COLLAPSE_FOR
            && let (Some(p), Some(b)) = (self.last_power, self.baseline)
        {
            return Some(Deaf::Collapsed { power_dbfs: dbfs(p), baseline_dbfs: dbfs(b) });
        }
        let quiet = now.saturating_duration_since(self.last_heard);
        if quiet >= self.silence_limit(scanning) {
            return Some(Deaf::Silent(quiet));
        }
        None
    }

    fn judge_power(&mut self, now: Instant, p: f64) {
        if self.learned < LEARN_SECS {
            self.learned += 1;
            let k = self.learned as f64;
            self.baseline = Some(self.baseline.map_or(p, |b| b + (p - b) / k));
            return;
        }
        let Some(b) = self.baseline else {
            self.baseline = Some(p);
            return;
        };
        if p < b * COLLAPSE_RATIO {
            self.low_since.get_or_insert(now);
        } else {
            self.low_since = None;
            // Only healthy seconds teach the baseline, so a slow slide into
            // deafness cannot drag the yardstick down with it.
            self.baseline = Some(b + (p - b) / BASELINE_TAU_SECS);
        }
    }

    /// A collapse was reported and only logged: start judging afresh, so the
    /// same stretch is not reported again every second.
    pub(crate) fn collapse_noted(&mut self) {
        self.relearn();
    }

    /// The dongle was reopened because of `why`.
    pub(crate) fn reopened(&mut self, now: Instant, why: &Deaf) {
        self.relearn();
        self.sum_sq = 0.0;
        self.n = 0;
        self.second_from = None;
        if matches!(why, Deaf::Silent(_)) {
            self.backoff = (self.backoff + 1).min(8);
        }
        self.last_heard = now;
    }

    /// One line for the log: the raw power against its baseline and the
    /// silence clock.
    pub(crate) fn report(&self, now: Instant, scanning: bool) -> String {
        let p = self.last_power.map_or("-".into(), |p| format!("{:.1} dBFS", dbfs(p)));
        let b = self.baseline.map_or("-".into(), |b| format!("{:.1} dBFS", dbfs(b)));
        format!(
            "raw power {p} (baseline {b}{}), squelch last open {} min ago, limit {} min",
            if self.learned < LEARN_SECS { ", learning" } else { "" },
            now.saturating_duration_since(self.last_heard).as_secs() / 60,
            self.silence_limit(scanning).as_secs() / 60,
        )
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn noise(amp: f32, n: usize) -> Vec<Complex32> {
        (0..n)
            .map(|i| {
                let s = if i % 2 == 0 { amp } else { -amp };
                Complex32::new(s, -s)
            })
            .collect()
    }

    /// Feeds `secs` seconds of blocks at `amp`, ticking once a second.
    fn run(w: &mut DeafWatch, t: &mut Instant, secs: u64, amp: f32, scanning: bool) -> Option<Deaf> {
        let mut out = None;
        for _ in 0..secs {
            w.observe(&noise(amp, 1000));
            *t += Duration::from_secs(1);
            if let Some(d) = w.tick(*t, Some(35.0), scanning) {
                out.get_or_insert(d);
            }
        }
        out
    }

    #[test]
    fn a_healthy_dongle_is_left_alone() {
        let mut t = Instant::now();
        let mut w = DeafWatch::new(t);
        for _ in 0..20 {
            assert_eq!(run(&mut w, &mut t, 60, 0.05, true), None);
            w.heard(t);
        }
    }

    #[test]
    fn half_an_hour_without_a_squelch_opening_reopens_a_scanner_and_backs_off() {
        let mut t = Instant::now();
        let mut w = DeafWatch::new(t);
        assert_eq!(run(&mut w, &mut t, 29 * 60, 0.05, true), None);
        let d = run(&mut w, &mut t, 61, 0.05, true);
        assert!(matches!(d, Some(Deaf::Silent(_))), "{d:?}");
        w.reopened(t, d.as_ref().unwrap());
        // Still nothing heard: the next try waits twice as long.
        assert_eq!(run(&mut w, &mut t, 59 * 60, 0.05, true), None);
        assert!(matches!(run(&mut w, &mut t, 61, 0.05, true), Some(Deaf::Silent(_))));
        // Something heard resets the backoff.
        w.heard(t);
        assert_eq!(w.silence_limit(true), SILENCE_SCANNING);
    }

    #[test]
    fn a_parked_radio_gets_longer() {
        let mut t = Instant::now();
        let mut w = DeafWatch::new(t);
        assert_eq!(run(&mut w, &mut t, 60 * 60, 0.05, false), None);
        assert!(matches!(run(&mut w, &mut t, 31 * 60, 0.05, false), Some(Deaf::Silent(_))));
    }

    #[test]
    fn the_front_end_noise_falling_twelve_db_for_a_minute_reopens_it() {
        let mut t = Instant::now();
        let mut w = DeafWatch::new(t);
        assert_eq!(run(&mut w, &mut t, 300, 0.05, true), None);
        w.heard(t);
        // A tuner that stopped amplifying: 20 dB less, for under a minute...
        assert_eq!(run(&mut w, &mut t, 50, 0.005, true), None);
        // ...then for a full minute.
        let d = run(&mut w, &mut t, 20, 0.005, true);
        assert!(matches!(d, Some(Deaf::Collapsed { .. })), "{d:?}");
    }

    #[test]
    fn a_gain_change_is_not_a_collapse() {
        let mut t = Instant::now();
        let mut w = DeafWatch::new(t);
        assert_eq!(run(&mut w, &mut t, 300, 0.05, true), None);
        // The operator turns the gain right down: the noise falls, legitimately.
        for _ in 0..200 {
            w.observe(&noise(0.005, 1000));
            t += Duration::from_secs(1);
            assert_eq!(w.tick(t, Some(5.0), true), None);
            w.heard(t);
        }
    }
}
