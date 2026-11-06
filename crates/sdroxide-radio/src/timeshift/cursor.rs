//! Reading the buffer back: finding any moment in it, and the samples from
//! there on, with the retunes met on the way.
//!
//! The cursor walks the files in time order. A retune is handed out on its own
//! ([`Step::Retuned`]) before the first sample received after it, so whoever
//! plays the samples can move the dial exactly at the hop. A gap — squelch mode
//! between transmissions, or a pause in the recording — is jumped, so playback
//! goes straight from one transmission to the next. At the newest sample the
//! cursor waits ([`Step::Waiting`]) for the recorder to write more.
//!
//! Std only (and the format), so it is tested on its own.

use std::io;
use std::path::{Path, PathBuf};
use std::time::{Duration, Instant};

use super::format::{Chunk, ChunkReader, Frame, MINUTE_US, Record, Tune, list_chunks, minute_of};

/// What a [`Cursor::read`] did.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Step {
    /// This many samples were appended.
    Samples(usize),
    /// The receiver retuned here; [`Cursor::take_tunes`] has where to. No
    /// samples were appended.
    Retuned,
    /// Nothing newer has been written yet.
    Waiting,
}

pub struct Cursor {
    dir: PathBuf,
    chunks: Vec<Chunk>,
    listed: Instant,
    /// The file being read, as an index into `chunks`.
    idx: usize,
    reader: Option<ChunkReader>,
    pub rate_hz: u32,
    frame: Vec<f32>,
    /// The next sample of `frame` to hand out.
    at: usize,
    frame_t_us: i64,
    pos_us: i64,
    tune: Option<Tune>,
    met: Vec<Tune>,
    /// Files skipped because they were made at another sample rate.
    pub foreign_rate: u32,
}

fn now_us() -> i64 {
    std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .map(|d| d.as_micros() as i64)
        .unwrap_or(0)
}

impl Cursor {
    /// Open the buffer in `dir`, at the sample rate of its newest file.
    pub fn open(dir: &Path) -> io::Result<Cursor> {
        let chunks = list_chunks(dir);
        let Some(last) = chunks.last() else {
            return Err(io::Error::new(io::ErrorKind::NotFound, "the buffer is empty"));
        };
        let rate_hz = ChunkReader::open(&last.path)?.header.rate_hz;
        Ok(Cursor {
            dir: dir.to_path_buf(),
            chunks,
            listed: Instant::now(),
            idx: 0,
            reader: None,
            rate_hz,
            frame: Vec::new(),
            at: 0,
            frame_t_us: 0,
            pos_us: 0,
            tune: None,
            met: Vec::new(),
            foreign_rate: 0,
        })
    }

    fn rate(&self) -> f64 {
        self.rate_hz.max(1) as f64
    }

    /// List the files again, keeping the place in the one being read.
    fn relist(&mut self) {
        let current = self.chunks.get(self.idx).map(|c| (c.minute_us, c.suffix));
        self.chunks = list_chunks(&self.dir);
        self.listed = Instant::now();
        if let Some(key) = current {
            match self.chunks.iter().position(|c| (c.minute_us, c.suffix) == key) {
                Some(i) => self.idx = i,
                // The file went (the recorder's tidy-up): carry on with the
                // first one after it.
                None => {
                    self.idx = self.chunks.iter().position(|c| (c.minute_us, c.suffix) > key).unwrap_or(self.chunks.len());
                    self.reader = None;
                }
            }
        }
    }

    fn relist_if_stale(&mut self) {
        if self.listed.elapsed() >= Duration::from_secs(1) {
            self.relist();
        }
    }

    /// The oldest and the newest moment held, in µs.
    pub fn span_us(&mut self) -> Option<(i64, i64)> {
        self.relist_if_stale();
        let first = self.chunks.first()?.minute_us;
        let last = self.chunks.last()?.minute_us;
        let now = now_us();
        let newest = if last >= minute_of(now) { now } else { last + MINUTE_US };
        Some((first, newest.max(self.pos_us).max(first)))
    }

    /// The time of the next sample to be handed out.
    pub fn position_us(&self) -> i64 {
        self.pos_us
    }

    /// Where the receiver stood at the position.
    pub fn tune(&self) -> Option<&Tune> {
        self.tune.as_ref()
    }

    /// The retunes met since last asked, oldest first.
    pub fn take_tunes(&mut self) -> Vec<Tune> {
        std::mem::take(&mut self.met)
    }

    fn open_idx(&mut self, i: usize) -> io::Result<bool> {
        self.idx = i;
        self.reader = None;
        let Some(c) = self.chunks.get(i) else { return Ok(false) };
        let r = ChunkReader::open(&c.path)?;
        if r.header.rate_hz != self.rate_hz {
            self.foreign_rate += 1;
            return Ok(false);
        }
        self.reader = Some(r);
        Ok(true)
    }

    fn frame_end_us(&self, f: &Frame) -> i64 {
        f.t_us + (f.n as f64 * 1e6 / self.rate()) as i64
    }

    fn load(&mut self, f: &Frame, skip_to_us: i64) -> io::Result<()> {
        let Some(r) = self.reader.as_mut() else { return Ok(()) };
        r.frame_data(f, &mut self.frame)?;
        self.frame_t_us = f.t_us;
        let n = self.frame.len() / 2;
        self.at = if skip_to_us > f.t_us {
            (((skip_to_us - f.t_us) as f64 * self.rate() / 1e6) as usize).min(n)
        } else {
            0
        };
        self.pos_us = self.frame_t_us + (self.at as f64 * 1e6 / self.rate()) as i64;
        Ok(())
    }

    /// Go to `t_us` — or, before the oldest sample, to the oldest; past the
    /// newest, to the newest. The receiver's tune there is the one retune
    /// [`Self::take_tunes`] then hands out.
    pub fn seek(&mut self, t_us: i64) -> io::Result<()> {
        self.relist();
        self.frame.clear();
        self.at = 0;
        self.met.clear();
        if self.chunks.is_empty() {
            return Err(io::Error::new(io::ErrorKind::NotFound, "the buffer is empty"));
        }
        let start = self.chunks.iter().rposition(|c| c.minute_us <= t_us).unwrap_or(0);
        // The last frame seen anywhere, for a target past the end.
        let mut last: Option<(usize, Frame, Option<Tune>)> = None;
        for i in start..self.chunks.len() {
            // A file that will not open (deleted under us, damaged) is skipped.
            if !self.open_idx(i).unwrap_or(false) {
                continue;
            }
            let mut tune: Option<Tune> = None;
            loop {
                let rec = match self.reader.as_mut() {
                    Some(r) => r.next()?,
                    None => None,
                };
                match rec {
                    Some(Record::Tune(t)) => tune = Some(t),
                    Some(Record::Frame(f)) => {
                        if self.frame_end_us(&f) > t_us {
                            self.load(&f, t_us)?;
                            if let Some(t) = tune.or_else(|| self.tune.clone()) {
                                self.tune = Some(t.clone());
                                self.met.push(t);
                            }
                            return Ok(());
                        }
                        last = Some((i, f, tune.clone()));
                    }
                    Some(_) => {}
                    None => break,
                }
            }
        }
        // Past the newest: stand at the end of the last frame.
        if let Some((i, f, tune)) = last {
            self.open_idx(i)?;
            if let Some(r) = self.reader.as_mut() {
                // Walk to just past that frame, so reading carries on after it.
                while let Some(rec) = r.next()? {
                    if matches!(&rec, Record::Frame(g) if g.data_at == f.data_at) {
                        break;
                    }
                }
            }
            self.load(&f, i64::MAX)?;
            if let Some(t) = tune.or_else(|| self.tune.clone()) {
                self.tune = Some(t.clone());
                self.met.push(t);
            }
        }
        Ok(())
    }

    /// Append up to `max` samples (interleaved I, Q) to `out`, or stop at a
    /// retune or at the newest sample.
    pub fn read(&mut self, max: usize, out: &mut Vec<f32>) -> io::Result<Step> {
        loop {
            let have = self.frame.len() / 2;
            if self.at < have {
                let k = (have - self.at).min(max);
                out.extend_from_slice(&self.frame[self.at * 2..(self.at + k) * 2]);
                self.at += k;
                self.pos_us = self.frame_t_us + (self.at as f64 * 1e6 / self.rate()) as i64;
                return Ok(Step::Samples(k));
            }
            if self.reader.is_none() {
                // The file in hand went (or could not be read): the one at
                // `idx` now is the next to read, then whatever follows it.
                let opened = self.idx < self.chunks.len() && self.open_idx(self.idx).unwrap_or(false);
                if !opened && !self.advance()? {
                    return Ok(Step::Waiting);
                }
            }
            let rec = match self.reader.as_mut() {
                Some(r) => r.next()?,
                None => None,
            };
            match rec {
                Some(Record::Tune(t)) => {
                    self.tune = Some(t.clone());
                    self.met.push(t);
                    return Ok(Step::Retuned);
                }
                Some(Record::Frame(f)) => {
                    // A frame starting later than where playback is jumps the
                    // gap; one starting a little earlier is the clock's jitter.
                    self.load(&f, 0)?;
                }
                Some(_) => {}
                None => {
                    // The end of this file as written so far. A newer file means
                    // this one is finished; none means this is the live edge.
                    self.relist_if_stale();
                    if self.idx + 1 < self.chunks.len() {
                        if !self.advance()? {
                            return Ok(Step::Waiting);
                        }
                    } else {
                        return Ok(Step::Waiting);
                    }
                }
            }
        }
    }

    /// Move to the next file that can be read. `false` when there is none.
    /// (Reading starts with a [`Self::seek`], which opens the first.)
    fn advance(&mut self) -> io::Result<bool> {
        let mut i = self.idx + 1;
        while i < self.chunks.len() {
            match self.open_idx(i) {
                Ok(true) => return Ok(true),
                Ok(false) => i += 1,
                // A file that will not open (being deleted, damaged): skip it.
                Err(_) => i += 1,
            }
        }
        self.idx = self.chunks.len().saturating_sub(1);
        Ok(false)
    }
}
