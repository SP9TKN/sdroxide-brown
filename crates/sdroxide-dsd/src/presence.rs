//! When a channel counts as digital. A sync word proves nothing: plain FM lines up with
//! one several times a minute, and then the decoder follows the "frame" for a while. What
//! counts is a check chance does not pass, which the decoder reports as points.

/// The rate samples are counted at.
const RATE: usize = 48_000;
/// Points that prove the signal: one CRC of the strong kind, or two of anything weaker.
const NEEDED: u32 = 3;
/// How long the proof lasts without another. Has to outlast D-Star's 420 ms between
/// checks with one of them missed to a fade, and a chance pass of a weak check goes stale
/// by this much before the next can add to it.
const RELEASE: usize = RATE;

/// Whether what is on the channel right now is digital.
#[derive(Debug, Default)]
pub struct Presence {
    digital: bool,
    score: u32,
    since_proof: usize,
}

impl Presence {
    /// `samples` of input have gone by, earning `points`.
    pub fn update(&mut self, samples: usize, points: u32) -> bool {
        if points > 0 {
            self.score = self.score.saturating_add(points).min(NEEDED);
            self.since_proof = 0;
            self.digital = self.digital || self.score >= NEEDED;
        } else {
            self.since_proof = self.since_proof.saturating_add(samples);
            if self.since_proof >= RELEASE {
                *self = Presence::default();
            }
        }
        self.digital
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const MS: usize = RATE / 1000;

    #[test]
    fn a_strong_check_counts_at_once() {
        let mut p = Presence::default();
        assert!(p.update(20 * MS, 3));
    }

    #[test]
    fn nothing_but_time_changes_nothing() {
        let mut p = Presence::default();
        for _ in 0..500 {
            assert!(!p.update(20 * MS, 0));
        }
    }

    #[test]
    fn two_weak_checks_far_apart_stay_chance() {
        let mut p = Presence::default();
        for _ in 0..50 {
            assert!(!p.update(20 * MS, 1));
            assert!(!p.update(RELEASE, 0));
            assert!(!p.update(20 * MS, 2));
            assert!(!p.update(RELEASE, 0));
        }
    }

    #[test]
    fn dmr_needs_two_hits_on_its_grid() {
        let mut p = Presence::default();
        assert!(!p.update(20 * MS, 2));
        assert!(!p.update(340 * MS, 0));
        assert!(p.update(20 * MS, 2));
    }

    #[test]
    fn it_stays_through_a_missed_check_and_lets_go_after_the_end() {
        let mut p = Presence::default();
        assert!(p.update(20 * MS, 3));
        for _ in 0..10 {
            assert!(p.update(420 * MS, 0));
            assert!(p.update(420 * MS, 0));
            assert!(p.update(20 * MS, 3));
        }
        assert!(p.update(RELEASE - 1, 0));
        assert!(!p.update(1, 0));
        // And later on it has to earn it again.
        assert!(!p.update(20 * MS, 2));
    }
}
