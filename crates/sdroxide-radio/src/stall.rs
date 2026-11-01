//! Where the engine thread's time goes when it falls behind.
//!
//! The dongle hands samples over through a ring, and when this thread stops
//! taking them for long enough the ring fills and the dongle's side reports
//! samples DROPPED, but not why. Each pass of the engine loop is split into
//! named parts here, and a pass that took too long says which of them took it.

use std::fmt::{self, Write as _};
use std::time::{Duration, Instant};

use tracing::warn;

/// A pass this slow is reported. A normal one is a block's worth of samples.
const SLOW: Duration = Duration::from_millis(250);
/// Longest label kept for the slowest command of a pass.
const LABEL_CHARS: usize = 60;

pub(crate) struct StallWatch {
    last: Instant,
    parts: Vec<(&'static str, Duration)>,
    slowest_cmd: Option<(String, Duration)>,
}

impl StallWatch {
    pub(crate) fn new() -> Self {
        StallWatch { last: Instant::now(), parts: Vec::with_capacity(16), slowest_cmd: None }
    }

    /// The time since the last mark went on `part`.
    pub(crate) fn mark(&mut self, part: &'static str) {
        let now = Instant::now();
        self.parts.push((part, now - self.last));
        self.last = now;
    }

    /// The time since the last mark went on waiting, which is not work.
    pub(crate) fn idle(&mut self) {
        self.last = Instant::now();
    }

    /// A short name for a command, cut off before a large one is formatted in full.
    pub(crate) fn label(cmd: &impl fmt::Debug) -> String {
        let mut out = Capped(String::new(), 0);
        let _ = write!(out, "{cmd:?}");
        out.0
    }

    pub(crate) fn command(&mut self, label: String, took: Duration) {
        if self.slowest_cmd.as_ref().is_none_or(|(_, t)| took > *t) {
            self.slowest_cmd = Some((label, took));
        }
    }

    /// The end of a pass: what is left of it is `rest`. Says so if it was slow.
    pub(crate) fn tick(&mut self) {
        self.mark("rest");
        let busy: Duration = self.parts.iter().map(|(_, d)| *d).sum();
        if busy >= SLOW {
            self.parts.sort_by(|a, b| b.1.cmp(&a.1));
            let mut parts = String::new();
            for (name, d) in self.parts.iter().take(4) {
                let _ = write!(parts, "{name} {} ms, ", d.as_millis());
            }
            let cmd = self
                .slowest_cmd
                .as_ref()
                .map(|(l, d)| format!("; slowest command {} ms: {l}", d.as_millis()))
                .unwrap_or_default();
            warn!("engine pass took {} ms: {}{cmd}", busy.as_millis(), parts.trim_end_matches(", "));
        }
        self.parts.clear();
        self.slowest_cmd = None;
    }
}

/// A writer that refuses everything past [`LABEL_CHARS`].
struct Capped(String, usize);

impl fmt::Write for Capped {
    fn write_str(&mut self, s: &str) -> fmt::Result {
        for c in s.chars() {
            if self.1 >= LABEL_CHARS {
                return Err(fmt::Error);
            }
            self.0.push(c);
            self.1 += 1;
        }
        Ok(())
    }
}
