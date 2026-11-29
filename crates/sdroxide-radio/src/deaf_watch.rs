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
//! - **Under its own floor** (SP9TKN, 2026-11-29). At 14:18 the 2 m dongle went
//!   deaf again: its raw power fell to a flat -46.5 dBFS, where in 117 normal
//!   readings since 26.11 it had never been under -32.5, and the scanner heard
//!   nothing. The silence rule would have waited half an hour, and one noise
//!   blip started it over. So the radio's normal floor is learned, per gain, as
//!   the lowest mean raw power of the recent minutes in which it heard
//!   something; raw power [`FLOOR_MARGIN_DB`] under that floor with nothing
//!   heard, for [`UNDER_FOR`], reopens the dongle. Unlike the baseline above it
//!   is never lifted by strong signals — it is the *lowest* level a working
//!   dongle showed — so the night of 25/26.11 does not trip it.

use std::collections::VecDeque;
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
/// Under the normal floor by this much (8 dB) counts as deaf...
pub(crate) const FLOOR_MARGIN_DB: f64 = 8.0;
/// ...for this long, with nothing heard for as long.
pub(crate) const UNDER_FOR: Duration = Duration::from_secs(3 * 60);
/// The longest the under-the-floor rule backs off to after reopens that did not help.
const UNDER_MAX: Duration = Duration::from_secs(60 * 60);
/// Minutes that heard something, kept per gain to learn the floor from (a day of them)...
const FLOOR_MINUTES: usize = 24 * 60;
/// ...and how many there have to be before the floor is trusted.
const FLOOR_MIN_MINUTES: usize = 10;

#[derive(Debug, Clone, PartialEq)]
pub(crate) enum Deaf {
    /// No squelch opening for this long.
    Silent(Duration),
    /// Raw power at this many dB under its baseline for [`COLLAPSE_FOR`].
    Collapsed { power_dbfs: f64, baseline_dbfs: f64 },
    /// Raw power [`FLOOR_MARGIN_DB`] under the lowest level of a working minute, with nothing
    /// heard, for [`UNDER_FOR`] (or longer, after reopens that did not help).
    UnderFloor { power_dbfs: f64, floor_dbfs: f64 },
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
    /// Per gain (half dB steps): the mean raw power of each recent minute in which the radio
    /// heard something. The lowest is its normal floor.
    floors: Vec<(i32, VecDeque<f64>)>,
    minute_sum: f64,
    minute_n: u32,
    minute_from: Option<Instant>,
    heard_in_minute: bool,
    /// Since when raw power has been under the floor by the margin.
    under_since: Option<Instant>,
    /// Reopens by the floor rule that have not been followed by a working minute.
    under_backoff: u32,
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
            floors: Vec::new(),
            minute_sum: 0.0,
            minute_n: 0,
            minute_from: None,
            heard_in_minute: false,
            under_since: None,
            under_backoff: 0,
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
        self.heard_in_minute = true;
    }

    fn gain_key(&self) -> i32 {
        self.gain.map_or(i32::MIN, |g| (g * 2.0).round() as i32)
    }

    /// The normal floor at the gain now, once enough working minutes are known.
    fn floor(&self) -> Option<f64> {
        let key = self.gain_key();
        let (_, ring) = self.floors.iter().find(|(g, _)| *g == key)?;
        (ring.len() >= FLOOR_MIN_MINUTES).then(|| ring.iter().copied().fold(f64::INFINITY, f64::min))
    }

    fn under_limit(&self) -> Duration {
        (UNDER_FOR * 2u32.saturating_pow(self.under_backoff)).min(UNDER_MAX)
    }

    /// One whole second's raw power `p`: the minute it belongs to, and whether it is under the
    /// floor. A minute teaches the floor only if something was heard in it and it was not
    /// itself under the floor, so a deaf stretch with a noise blip cannot drag it down.
    fn judge_floor(&mut self, now: Instant, p: f64) {
        let margin = 10f64.powf(-FLOOR_MARGIN_DB / 10.0);
        let from = *self.minute_from.get_or_insert(now);
        self.minute_sum += p;
        self.minute_n += 1;
        if now.saturating_duration_since(from) >= Duration::from_secs(60) {
            let mean = self.minute_sum / self.minute_n as f64;
            if self.heard_in_minute && self.floor().is_none_or(|f| mean >= f * margin) {
                let key = self.gain_key();
                let ring = match self.floors.iter().position(|(g, _)| *g == key) {
                    Some(i) => &mut self.floors[i].1,
                    None => {
                        self.floors.push((key, VecDeque::new()));
                        &mut self.floors.last_mut().expect("just pushed").1
                    }
                };
                if ring.len() == FLOOR_MINUTES {
                    ring.pop_front();
                }
                ring.push_back(mean);
                self.under_backoff = 0;
            }
            self.minute_sum = 0.0;
            self.minute_n = 0;
            self.minute_from = Some(now);
            self.heard_in_minute = false;
        }
        match self.floor() {
            Some(f) if p < f * margin => {
                self.under_since.get_or_insert(now);
            }
            _ => self.under_since = None,
        }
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
            // Another gain has its own floor; this stretch is judged afresh against it.
            self.under_since = None;
        }
        let from = *self.second_from.get_or_insert(now);
        if now.saturating_duration_since(from) >= Duration::from_secs(1) && self.n > 0 {
            let p = self.sum_sq / self.n as f64;
            self.sum_sq = 0.0;
            self.n = 0;
            self.second_from = Some(now);
            self.last_power = Some(p);
            self.judge_power(now, p);
            self.judge_floor(now, p);
        }
        if let (Some(since), Some(f), Some(p)) = (self.under_since, self.floor(), self.last_power)
            && now.saturating_duration_since(since) >= self.under_limit()
            && now.saturating_duration_since(self.last_heard) >= UNDER_FOR
        {
            return Some(Deaf::UnderFloor { power_dbfs: dbfs(p), floor_dbfs: dbfs(f) });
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
        if matches!(why, Deaf::UnderFloor { .. }) {
            self.under_backoff = (self.under_backoff + 1).min(8);
        }
        // The floors are the dongle's at each gain, not this session's: kept.
        self.under_since = None;
        self.minute_sum = 0.0;
        self.minute_n = 0;
        self.minute_from = None;
        self.heard_in_minute = false;
        self.last_heard = now;
    }

    /// One line for the log: the raw power against its baseline and the
    /// silence clock.
    pub(crate) fn report(&self, now: Instant, scanning: bool) -> String {
        let p = self.last_power.map_or("-".into(), |p| format!("{:.1} dBFS", dbfs(p)));
        let b = self.baseline.map_or("-".into(), |b| format!("{:.1} dBFS", dbfs(b)));
        let f = match self.floor() {
            Some(f) => format!("{:.1} dBFS", dbfs(f)),
            None => {
                let key = self.gain_key();
                let n = self.floors.iter().find(|(g, _)| *g == key).map_or(0, |(_, r)| r.len());
                format!("learning {n}/{FLOOR_MIN_MINUTES} min")
            }
        };
        format!(
            "raw power {p} (baseline {b}{}, floor {f}), squelch last open {} min ago, limit {} min",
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

    /// Feeds `secs` seconds at `amp`, the radio hearing something every second.
    fn run_heard(w: &mut DeafWatch, t: &mut Instant, secs: u64, amp: f32) -> Option<Deaf> {
        let mut out = None;
        for _ in 0..secs {
            w.observe(&noise(amp, 1000));
            *t += Duration::from_secs(1);
            w.heard(*t);
            if let Some(d) = w.tick(*t, Some(35.0), true) {
                out.get_or_insert(d);
            }
        }
        out
    }

    /// Feeds `secs` seconds at `amp`, nothing heard, as the engine does: a collapse is only
    /// noted. The first verdict that reopens, if any.
    fn run_engine(w: &mut DeafWatch, t: &mut Instant, secs: u64, amp: f32) -> Option<Deaf> {
        for _ in 0..secs {
            w.observe(&noise(amp, 1000));
            *t += Duration::from_secs(1);
            match w.tick(*t, Some(35.0), true) {
                Some(Deaf::Collapsed { .. }) => w.collapse_noted(),
                Some(d) => return Some(d),
                None => {}
            }
        }
        None
    }

    /// SP9TKN, 2026-11-29: 14 dB under anything a working dongle showed, nothing heard, for three
    /// minutes - reopened, and if the reopen did not help, again only after twice as long.
    #[test]
    fn a_dongle_far_under_its_own_floor_hearing_nothing_is_reopened_after_three_minutes() {
        let mut t = Instant::now();
        let mut w = DeafWatch::new(t);
        // Twenty working minutes: the floor is learned.
        assert_eq!(run_heard(&mut w, &mut t, 20 * 60, 0.05), None);
        // Deaf: 14 dB down, nothing heard. Not yet at two and a half minutes...
        assert_eq!(run_engine(&mut w, &mut t, 150, 0.01), None);
        // ...at three.
        let d = run_engine(&mut w, &mut t, 40, 0.01);
        assert!(matches!(d, Some(Deaf::UnderFloor { .. })), "{d:?}");
        w.reopened(t, d.as_ref().unwrap());
        // Still deaf: the next one waits six minutes, not three.
        assert_eq!(run_engine(&mut w, &mut t, 5 * 60, 0.01), None);
        let d = run_engine(&mut w, &mut t, 70, 0.01);
        assert!(matches!(d, Some(Deaf::UnderFloor { .. })), "{d:?}");
    }

    /// The night of 25/26.11: strong signals lift the level, then go; the dongle falls back to its
    /// ordinary quiet, nothing heard for twenty minutes. That is its floor, not under it.
    #[test]
    fn ordinary_quiet_after_strong_signals_is_not_under_the_floor() {
        let mut t = Instant::now();
        let mut w = DeafWatch::new(t);
        assert_eq!(run_heard(&mut w, &mut t, 15 * 60, 0.05), None);
        assert_eq!(run_heard(&mut w, &mut t, 30 * 60, 0.5), None);
        assert_eq!(run_engine(&mut w, &mut t, 20 * 60, 0.05), None);
    }

    /// A noise blip heard while deaf does not teach the floor its deaf level.
    #[test]
    fn a_blip_heard_while_deaf_does_not_lower_the_floor() {
        let mut t = Instant::now();
        let mut w = DeafWatch::new(t);
        assert_eq!(run_heard(&mut w, &mut t, 20 * 60, 0.05), None);
        let floor = w.floor().unwrap();
        // Deaf, with something "heard" every minute.
        for _ in 0..10 {
            let _ = run_engine(&mut w, &mut t, 60, 0.01);
            w.heard(t);
        }
        let now = w.floor().unwrap();
        assert!(now > floor * 0.5, "the floor went from {floor} to {now}");
    }

    /// Nothing is judged before the floor is known: a dongle deaf from the start is left to the
    /// silence rule.
    #[test]
    fn no_floor_no_verdict() {
        let mut t = Instant::now();
        let mut w = DeafWatch::new(t);
        assert_eq!(run_engine(&mut w, &mut t, 10 * 60, 0.01), None);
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
