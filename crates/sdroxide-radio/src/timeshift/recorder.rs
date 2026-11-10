//! The recorder: a thread of its own that takes the engine's blocks, packs
//! them into frames, compresses them and writes one file a minute, keeping the
//! buffer to the hours chosen and the disk from filling up.
//!
//! The engine never waits for it. Blocks go over a bounded channel with
//! `try_send`; a disk that falls behind (or is unplugged) costs recorded
//! samples, counted and reported, never received ones.
//!
//! In squelch mode the last [`PREROLL_US`] of signal waits in memory, so a
//! transmission is kept from a little before the squelch opened, and the
//! recording runs on [`HANG_US`] after it closed. A scanner hopping in the
//! meantime is followed: the retunes wait in the same queue as the samples.
//!
//! Std only (and the format), so it is tested on its own.

use std::collections::VecDeque;
use std::io;
use std::path::{Path, PathBuf};
use std::sync::mpsc::{Receiver, RecvTimeoutError, SyncSender, TrySendError, sync_channel};
use std::sync::{Arc, Mutex};
use std::time::{Duration, Instant};

use super::format::{
    self, ChunkWriter, Header, MarkLine, Tune, chunk_name, list_chunks, minute_of,
};

/// Samples per frame: about 130 ms at 250 kS/s. A retune or a squelch edge
/// ends a frame early.
pub const FRAME_SAMPLES: usize = 32_768;
/// How much signal waits in memory before a squelch opens.
pub const PREROLL_US: i64 = 3_000_000;
/// How long the recording runs on after the squelch closed.
pub const HANG_US: i64 = 2_000_000;
/// A transmission shorter than this is not listed.
pub const MIN_MARK_MS: i64 = 300;
/// Below this much free space the oldest files go early, and below
/// [`FREE_STOP`] nothing is written.
pub const FREE_LOW: u64 = 3 << 30;
pub const FREE_STOP: u64 = 1 << 30;
/// Channel depth, in messages (a block is a few milliseconds of signal).
pub const QUEUE: usize = 1024;

/// What the engine sends.
pub enum Msg {
    /// Eight-bit pairs exactly as the front end delivered them.
    U8 { wall_us: i64, data: Vec<u8> },
    /// Sixteen-bit pairs, for samples that are not on the eight-bit grid.
    I16 { wall_us: i64, data: Vec<i16> },
    /// The receiver now stands here (its `t_us` is filled in by the recorder).
    Tune(Tune),
    /// The squelch opened (`true`) or closed.
    Gate(bool),
    /// What the transmission closing next was: digital "voice" or "data" (no
    /// speech heard), analog "speech" or "quiet" (no voice heard). Sent just
    /// before its `Gate(false)`.
    Kind(&'static str),
}

/// How a recorder is set up. Changing any of it means a new recorder.
#[derive(Debug, Clone, PartialEq)]
pub struct RecConfig {
    pub dir: PathBuf,
    pub keep_us: i64,
    pub squelch_mode: bool,
    pub rate_hz: u32,
    pub radio: u32,
}

/// What the recorder reports.
#[derive(Debug, Clone, Default, PartialEq)]
pub struct Status {
    pub writing: bool,
    pub bytes: u64,
    pub oldest_unix: i64,
    pub newest_unix: i64,
    pub ratio: f32,
    pub dropped: u64,
    pub error: Option<String>,
}

pub struct Recorder {
    tx: Option<SyncSender<Msg>>,
    pub status: Arc<Mutex<Status>>,
    join: Option<std::thread::JoinHandle<()>>,
    dropped: u64,
    pub cfg: RecConfig,
}

impl Recorder {
    /// Start the thread. `on_thread` runs first on it (the engine uses it to
    /// lower the thread's priority).
    pub fn start(cfg: RecConfig, on_thread: Option<fn()>) -> io::Result<Recorder> {
        std::fs::create_dir_all(&cfg.dir)?;
        let (tx, rx) = sync_channel(QUEUE);
        let status = Arc::new(Mutex::new(Status::default()));
        let st = status.clone();
        let c = cfg.clone();
        let join = std::thread::Builder::new()
            .name(format!("iq-buffer-{}", cfg.radio))
            .spawn(move || {
                if let Some(f) = on_thread {
                    f();
                }
                Worker::new(c, st).run(rx);
            })?;
        Ok(Recorder { tx: Some(tx), status, join: Some(join), dropped: 0, cfg })
    }

    /// Hand a message over without waiting. `false` when the queue was full
    /// (the message is dropped and counted) or the thread has gone.
    pub fn send(&mut self, m: Msg) -> bool {
        let Some(tx) = &self.tx else { return false };
        match tx.try_send(m) {
            Ok(()) => true,
            Err(TrySendError::Full(_)) => {
                self.dropped += 1;
                if let Ok(mut s) = self.status.lock() {
                    s.dropped = self.dropped;
                }
                false
            }
            Err(TrySendError::Disconnected(_)) => false,
        }
    }

    /// Hand a message over, waiting for room (tests, and nothing on the
    /// engine's own thread).
    pub fn send_wait(&mut self, m: Msg) -> bool {
        self.tx.as_ref().is_some_and(|tx| tx.send(m).is_ok())
    }

    /// Close the channel and wait for the thread to finish its file.
    pub fn finish(mut self) {
        self.tx = None;
        if let Some(j) = self.join.take() {
            let _ = j.join();
        }
    }

    pub fn snapshot(&self) -> Status {
        self.status.lock().map(|s| s.clone()).unwrap_or_default()
    }
}

impl Drop for Recorder {
    /// Close the channel; the thread finishes its file and ends by itself.
    /// Not joined: a disk that hangs must not hang the engine with it.
    fn drop(&mut self) {
        self.tx = None;
        self.join.take();
    }
}

/// Something waiting to be written: in squelch mode, in the pre-roll queue.
enum Item {
    Frame { t_us: i64, u8s: Option<Vec<u8>>, i16s: Option<Vec<i16>> },
    Tune(Tune),
    Mark { t_us: i64, open: bool },
}

impl Item {
    fn samples(&self) -> usize {
        match self {
            Item::Frame { u8s: Some(d), .. } => d.len() / 2,
            Item::Frame { i16s: Some(d), .. } => d.len() / 2,
            _ => 0,
        }
    }
}

pub(crate) fn now_us() -> i64 {
    std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .map(|d| d.as_micros() as i64)
        .unwrap_or(0)
}

struct Worker {
    cfg: RecConfig,
    status: Arc<Mutex<Status>>,
    writer: Option<ChunkWriter>,
    writer_minute: i64,
    /// The sample clock: the time of the first sample counted, and how many
    /// have been counted since.
    clock: Option<(i64, u64)>,
    pend_u8: Vec<u8>,
    pend_i16: Vec<i16>,
    pend_t_us: i64,
    tune: Option<Tune>,
    /// A tune that came before the first sample: it is placed on that sample.
    tune_unplaced: bool,
    gate_open: bool,
    /// Squelch mode: writing until this time (the hang after a close).
    active_until: Option<i64>,
    preroll: VecDeque<Item>,
    preroll_samples: usize,
    /// The tune in force at the front of the pre-roll queue.
    preroll_base: Option<Tune>,
    /// The transmission open now: when it started, where.
    mark_open: Option<(i64, f64, String)>,
    /// What the open transmission was, once the engine has said (`Msg::Kind`).
    mark_kind: &'static str,
    /// Bytes on disk, kept up to date as files are written and deleted.
    disk_bytes: u64,
    /// The oldest minute on disk, as of the last tidy-up.
    oldest_minute: Option<i64>,
    raw_lately: u64,
    comp_lately: u64,
    last_flush: Instant,
    last_status: Instant,
    last_prune: Instant,
    /// Writing has been stopped (no room, or the folder is gone) until this.
    blocked_until: Option<Instant>,
}

impl Worker {
    fn new(cfg: RecConfig, status: Arc<Mutex<Status>>) -> Worker {
        let disk_bytes = list_chunks(&cfg.dir).iter().map(|c| c.len).sum();
        Worker {
            cfg,
            status,
            writer: None,
            writer_minute: i64::MIN,
            clock: None,
            pend_u8: Vec::with_capacity(FRAME_SAMPLES * 2),
            pend_i16: Vec::new(),
            pend_t_us: 0,
            tune: None,
            tune_unplaced: false,
            gate_open: false,
            active_until: None,
            preroll: VecDeque::new(),
            preroll_samples: 0,
            preroll_base: None,
            mark_open: None,
            mark_kind: "",
            disk_bytes,
            oldest_minute: None,
            raw_lately: 0,
            comp_lately: 0,
            last_flush: Instant::now(),
            last_status: Instant::now() - Duration::from_secs(60),
            last_prune: Instant::now() - Duration::from_secs(3600),
            blocked_until: None,
        }
    }

    fn run(mut self, rx: Receiver<Msg>) {
        self.prune();
        self.publish();
        loop {
            match rx.recv_timeout(Duration::from_millis(500)) {
                Ok(m) => self.handle(m),
                Err(RecvTimeoutError::Timeout) => {}
                Err(RecvTimeoutError::Disconnected) => break,
            }
            if self.last_flush.elapsed() >= Duration::from_secs(1) {
                self.flush();
            }
            if self.last_status.elapsed() >= Duration::from_secs(2) {
                self.publish();
            }
        }
        // The engine let go: finish what is in hand.
        self.end_frame();
        if self.gate_open {
            let t = self.clock_now();
            self.close_mark(t);
        }
        self.flush();
        self.writer = None;
        self.publish();
    }

    fn rate(&self) -> f64 {
        self.cfg.rate_hz.max(1) as f64
    }

    /// The time of the next sample on the sample clock.
    fn clock_now(&self) -> i64 {
        match self.clock {
            Some((t0, n)) => t0 + (n as f64 * 1e6 / self.rate()) as i64,
            None => now_us(),
        }
    }

    /// Where a block of `n` samples that arrived at `wall_us` starts: on the
    /// sample clock while it agrees with the wall clock, re-anchored when they
    /// part (samples lost upstream, a pause in the stream).
    fn place_block(&mut self, wall_us: i64, n: usize) -> i64 {
        let span = (n as f64 * 1e6 / self.rate()) as i64;
        let wall_start = wall_us - span;
        let t = match self.clock {
            Some(_) => {
                let t = self.clock_now();
                if (t - wall_start).abs() > 400_000 {
                    // A jump: the frame being packed must not straddle it.
                    self.end_frame();
                    self.clock = Some((wall_start, 0));
                    wall_start
                } else {
                    t
                }
            }
            None => {
                self.clock = Some((wall_start, 0));
                wall_start
            }
        };
        if let Some((_, c)) = self.clock.as_mut() {
            *c += n as u64;
        }
        t
    }

    fn handle(&mut self, m: Msg) {
        match m {
            Msg::U8 { wall_us, data } => {
                let n = data.len() / 2;
                if !self.pend_i16.is_empty() {
                    self.end_frame();
                }
                let t = self.place_block(wall_us, n);
                self.place_first_tune(t);
                if self.pend_u8.is_empty() {
                    self.pend_t_us = t;
                }
                let mut rest = &data[..n * 2];
                while !rest.is_empty() {
                    let room = FRAME_SAMPLES * 2 - self.pend_u8.len();
                    let take = room.min(rest.len());
                    self.pend_u8.extend_from_slice(&rest[..take]);
                    rest = &rest[take..];
                    if self.pend_u8.len() >= FRAME_SAMPLES * 2 {
                        let t0 = self.pend_t_us;
                        self.end_frame();
                        self.pend_t_us = t0 + (FRAME_SAMPLES as f64 * 1e6 / self.rate()) as i64;
                    }
                }
            }
            Msg::I16 { wall_us, data } => {
                let n = data.len() / 2;
                if !self.pend_u8.is_empty() {
                    self.end_frame();
                }
                let t = self.place_block(wall_us, n);
                self.place_first_tune(t);
                if self.pend_i16.is_empty() {
                    self.pend_t_us = t;
                }
                self.pend_i16.extend_from_slice(&data[..n * 2]);
                if self.pend_i16.len() >= FRAME_SAMPLES * 2 {
                    self.end_frame();
                }
            }
            Msg::Tune(mut tune) => {
                if self.clock.is_none() {
                    // Before the first sample: where it lands is not known yet.
                    self.tune = Some(tune);
                    self.tune_unplaced = true;
                    return;
                }
                self.end_frame();
                tune.t_us = self.clock_now();
                self.tune = Some(tune.clone());
                self.output(Item::Tune(tune));
            }
            Msg::Kind(kind) => self.mark_kind = kind,
            Msg::Gate(open) => {
                if open == self.gate_open {
                    return;
                }
                if self.clock.is_none() {
                    self.gate_open = open;
                    return;
                }
                self.end_frame();
                let t = self.clock_now();
                self.gate_open = open;
                if open {
                    let (dial, name) = self
                        .tune
                        .as_ref()
                        .map(|t| (t.list_hz.unwrap_or(t.dial_hz), t.name.clone()))
                        .unwrap_or((0.0, String::new()));
                    self.mark_open = Some((t, dial, name));
                    self.mark_kind = "";
                    if self.cfg.squelch_mode {
                        self.start_active();
                    }
                } else {
                    self.close_mark(t);
                    if self.cfg.squelch_mode {
                        self.active_until = Some(t + HANG_US);
                    }
                }
                self.output(Item::Mark { t_us: t, open });
                self.publish();
            }
        }
    }

    /// Put a tune that arrived before any sample on the first one.
    fn place_first_tune(&mut self, t_us: i64) {
        if !self.tune_unplaced {
            return;
        }
        self.tune_unplaced = false;
        if let Some(mut tn) = self.tune.clone() {
            tn.t_us = t_us;
            self.tune = Some(tn.clone());
            self.output(Item::Tune(tn));
        }
    }

    fn close_mark(&mut self, t_us: i64) {
        if let Some((start, dial, name)) = self.mark_open.take() {
            let (start_ms, end_ms) = (start / 1000, t_us / 1000);
            if end_ms - start_ms >= MIN_MARK_MS {
                let _ = format::append_mark(
                    &self.cfg.dir,
                    &MarkLine { start_ms, end_ms, dial_hz: dial, name, kind: self.mark_kind.to_string() },
                );
            }
        }
    }

    /// Turn the samples packed so far into a frame.
    fn end_frame(&mut self) {
        if !self.pend_u8.is_empty() {
            let d = std::mem::replace(&mut self.pend_u8, Vec::with_capacity(FRAME_SAMPLES * 2));
            let t = self.pend_t_us;
            self.output(Item::Frame { t_us: t, u8s: Some(d), i16s: None });
        }
        if !self.pend_i16.is_empty() {
            let d = std::mem::take(&mut self.pend_i16);
            let t = self.pend_t_us;
            self.output(Item::Frame { t_us: t, u8s: None, i16s: Some(d) });
        }
    }

    /// Squelch mode: the squelch opened — write what waited, then carry on.
    fn start_active(&mut self) {
        // Still in the hang after the last one: nothing is waiting.
        let resuming = self.active_until.is_some();
        self.active_until = Some(i64::MAX);
        if resuming {
            return;
        }
        // The tune in force at the front of what waited goes first, so the
        // pre-roll plays on the frequency it was received on.
        if let Some(mut base) = self.preroll_base.take() {
            if let Some(front) = self.preroll.front() {
                base.t_us = Self::item_time(front);
            }
            self.write(Item::Tune(base));
        }
        while let Some(it) = self.preroll.pop_front() {
            self.write(it);
        }
        self.preroll_samples = 0;
    }

    fn item_time(it: &Item) -> i64 {
        match it {
            Item::Frame { t_us, .. } | Item::Mark { t_us, .. } => *t_us,
            Item::Tune(t) => t.t_us,
        }
    }

    fn output(&mut self, it: Item) {
        if !self.cfg.squelch_mode {
            self.write(it);
            return;
        }
        let t = Self::item_time(&it);
        if let Some(until) = self.active_until {
            if self.gate_open || t <= until {
                self.write(it);
                return;
            }
            // The hang is over: back to waiting.
            self.active_until = None;
            self.preroll_base = self.tune.clone();
            self.publish();
        }
        // Waiting: keep the last few seconds, oldest out first.
        self.preroll_samples += it.samples();
        self.preroll.push_back(it);
        let limit = (PREROLL_US as f64 * self.rate() / 1e6) as usize;
        while self.preroll_samples > limit {
            match self.preroll.pop_front() {
                Some(old) => {
                    self.preroll_samples -= old.samples();
                    if let Item::Tune(t) = old {
                        self.preroll_base = Some(t);
                    }
                }
                None => break,
            }
        }
    }

    /// Put an item into the file of its minute.
    fn write(&mut self, it: Item) {
        let t = Self::item_time(&it);
        if !self.ensure_writer(t) {
            return;
        }
        let Some(w) = self.writer.as_mut() else { return };
        let before = w.bytes();
        let res = match &it {
            Item::Frame { t_us, u8s: Some(d), .. } => {
                self.raw_lately += d.len() as u64;
                w.frame_u8(*t_us, d).map(|c| self.comp_lately += c as u64)
            }
            Item::Frame { t_us, i16s: Some(d), .. } => {
                self.raw_lately += d.len() as u64 * 2;
                w.frame_i16(*t_us, d).map(|c| self.comp_lately += c as u64)
            }
            Item::Frame { .. } => Ok(()),
            Item::Tune(tn) => w.tune(tn),
            Item::Mark { t_us, open } => w.mark(*t_us, *open),
        };
        self.disk_bytes += w.bytes() - before;
        if let Err(e) = res {
            let why = format!("writing {}: {e}", w.path().display());
            self.fail(why);
        }
    }

    fn fail(&mut self, why: String) {
        self.writer = None;
        self.writer_minute = i64::MIN;
        self.blocked_until = Some(Instant::now() + Duration::from_secs(30));
        if let Ok(mut s) = self.status.lock() {
            s.error = Some(why);
        }
    }

    /// Make sure the file of `t_us`'s minute is the one open, opening it (and
    /// tidying up the buffer) when the minute changes.
    fn ensure_writer(&mut self, t_us: i64) -> bool {
        let minute = minute_of(t_us);
        if self.writer.is_some() && minute == self.writer_minute {
            return true;
        }
        if let Some(until) = self.blocked_until {
            if Instant::now() < until {
                return false;
            }
            self.blocked_until = None;
        }
        // Close the previous minute.
        if let Some(mut w) = self.writer.take() {
            let _ = w.flush();
        }
        self.prune();
        if let Some((free, _)) = sdroxide_free_space(&self.cfg.dir) {
            if free < FREE_STOP {
                self.fail(format!(
                    "the disk under {} is full — recording paused",
                    self.cfg.dir.display()
                ));
                return false;
            }
        }
        if let Err(e) = std::fs::create_dir_all(&self.cfg.dir) {
            self.fail(format!("cannot create {}: {e}", self.cfg.dir.display()));
            return false;
        }
        let header = Header { rate_hz: self.cfg.rate_hz, radio: self.cfg.radio, start_us: minute };
        let mut opened = None;
        for suffix in 0..100 {
            let path = self.cfg.dir.join(chunk_name(minute, suffix));
            match ChunkWriter::create(&path, header) {
                Ok(w) => {
                    opened = Some(w);
                    break;
                }
                Err(e) if e.kind() == io::ErrorKind::AlreadyExists => continue,
                Err(e) => {
                    self.fail(format!("cannot create {}: {e}", path.display()));
                    return false;
                }
            }
        }
        let Some(mut w) = opened else {
            self.fail("too many files for one minute".into());
            return false;
        };
        // Every file starts with where the receiver stands, so it can be
        // played from its first frame without the file before it.
        if let Some(mut tn) = self.tune.clone() {
            tn.t_us = tn.t_us.max(minute);
            let _ = w.tune(&tn);
        }
        self.disk_bytes += w.bytes();
        self.writer = Some(w);
        self.writer_minute = minute;
        if self.oldest_minute.is_none() {
            self.oldest_minute = Some(minute);
        }
        if let Ok(mut s) = self.status.lock() {
            s.error = None;
        }
        true
    }

    /// Delete what is older than the retention — and, with the disk getting
    /// full, the oldest files beyond that, never the minute being written.
    fn prune(&mut self) {
        let chunks = list_chunks(&self.cfg.dir);
        let cutoff = now_us() - self.cfg.keep_us;
        let mut total: u64 = chunks.iter().map(|c| c.len).sum();
        let mut free = sdroxide_free_space(&self.cfg.dir).map(|(f, _)| f);
        let mut removed_any = false;
        let mut oldest = None;
        for c in &chunks {
            if c.minute_us >= self.writer_minute && self.writer_minute != i64::MIN {
                break;
            }
            let old = c.minute_us + format::MINUTE_US <= cutoff;
            let tight = free.is_some_and(|f| f < FREE_LOW);
            if !(old || tight) {
                break;
            }
            if c.minute_us >= minute_of(now_us()) {
                break;
            }
            if std::fs::remove_file(&c.path).is_ok() {
                total = total.saturating_sub(c.len);
                free = free.map(|f| f + c.len);
                removed_any = true;
            }
        }
        for c in &chunks {
            if c.path.exists() {
                oldest = Some(c.minute_us);
                break;
            }
        }
        self.oldest_minute = oldest;
        // Called with no file open, so the listing is the whole of it.
        self.disk_bytes = total;
        if removed_any || self.last_prune.elapsed() >= Duration::from_secs(3600) {
            let oldest_ms = oldest.unwrap_or(cutoff) / 1000;
            let _ = format::prune_marks(&self.cfg.dir, oldest_ms);
            self.last_prune = Instant::now();
        }
    }

    fn flush(&mut self) {
        if let Some(w) = self.writer.as_mut() {
            if let Err(e) = w.flush() {
                let why = format!("writing {}: {e}", w.path().display());
                self.fail(why);
            }
        }
        self.last_flush = Instant::now();
    }

    fn publish(&mut self) {
        self.last_status = Instant::now();
        let writing = self.writer.is_some()
            && (!self.cfg.squelch_mode || self.gate_open || self.active_until.is_some());
        let ratio = if self.raw_lately > 0 { self.comp_lately as f32 / self.raw_lately as f32 } else { 0.0 };
        if self.raw_lately > 64 << 20 {
            // Keep "lately" to about the last couple of minutes.
            self.raw_lately /= 2;
            self.comp_lately /= 2;
        }
        if let Ok(mut s) = self.status.lock() {
            s.writing = writing;
            s.bytes = self.disk_bytes;
            s.oldest_unix = self.oldest_minute.or(self.writer.is_some().then_some(self.writer_minute)).map_or(0, |m| m / 1_000_000);
            if self.writer.is_some() {
                s.newest_unix = s.newest_unix.max(self.writer_minute / 1_000_000);
            }
            if ratio > 0.0 {
                s.ratio = ratio;
            }
        }
    }
}

/// Free space where the buffer is written. A seam so the tests need no disk
/// that is actually filling up.
fn sdroxide_free_space(dir: &Path) -> Option<(u64, u64)> {
    #[cfg(test)]
    {
        let _ = dir;
        return None;
    }
    #[cfg(not(test))]
    {
        free_space_hook(dir)
    }
}

/// Set by the crate (`super::set_free_space`) to the config crate's probe;
/// the recorder itself stays free of that dependency.
#[cfg(not(test))]
fn free_space_hook(dir: &Path) -> Option<(u64, u64)> {
    let f = FREE_SPACE.lock().ok().and_then(|g| *g)?;
    f(dir)
}

pub(crate) static FREE_SPACE: Mutex<Option<fn(&Path) -> Option<(u64, u64)>>> = Mutex::new(None);

#[cfg(test)]
mod tests {
    use super::*;
    use crate::timeshift::format::{ChunkReader, Record, list_chunks, read_marks};

    fn tune(dial_hz: f64, list_hz: Option<f64>) -> Tune {
        Tune {
            t_us: 0,
            center_hz: 437_550_000.0,
            dial_hz,
            list_hz,
            mode: "SSTV-FM".into(),
            name: String::new(),
            gain_db: None,
        }
    }

    /// A satellite pass: the chunk follows the Doppler-corrected dial, so the
    /// playback stays on the signal, while the list names the transmission by
    /// the published downlink (SP9TKN, 2026-11-10).
    #[test]
    fn a_satellite_pass_records_where_it_listened_and_lists_the_downlink() {
        let dir = std::env::temp_dir().join(format!("sdroxide-ts-sat-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        let cfg = RecConfig {
            dir: dir.clone(),
            keep_us: 3_600_000_000,
            squelch_mode: false,
            rate_hz: 250_000,
            radio: 1,
        };
        let mut rec = Recorder::start(cfg, None).unwrap();
        // 0.1 s blocks of an empty band, stamped with the wall clock at their end.
        let block = vec![128u8; 2 * 25_000];
        let t0 = 1_794_334_920_000_000i64;
        let mut at = t0;
        let mut feed = |rec: &mut Recorder, blocks: usize| {
            for _ in 0..blocks {
                at += 100_000;
                rec.send_wait(Msg::U8 { wall_us: at, data: block.clone() });
            }
        };
        rec.send_wait(Msg::Tune(tune(437_558_300.0, Some(437_550_000.0))));
        feed(&mut rec, 5);
        rec.send_wait(Msg::Gate(true));
        feed(&mut rec, 10);
        rec.send_wait(Msg::Tune(tune(437_558_250.0, Some(437_550_000.0))));
        feed(&mut rec, 10);
        rec.send_wait(Msg::Gate(false));
        feed(&mut rec, 5);
        rec.finish();

        let marks = read_marks(&dir);
        assert_eq!(marks.len(), 1, "one transmission listed");
        assert_eq!(marks[0].dial_hz, 437_550_000.0, "the list keeps the downlink");

        let mut dials = Vec::new();
        for c in list_chunks(&dir) {
            let mut r = ChunkReader::open(&c.path).unwrap();
            while let Some(record) = r.next().unwrap() {
                if let Record::Tune(t) = record {
                    assert_eq!(t.list_hz, None, "the list frequency is not stored");
                    dials.push(t.dial_hz);
                }
            }
        }
        assert!(dials.contains(&437_558_300.0), "{dials:?}");
        assert!(dials.contains(&437_558_250.0), "{dials:?}");
        let _ = std::fs::remove_dir_all(&dir);
    }
}
