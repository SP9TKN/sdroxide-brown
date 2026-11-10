//! The I/Q ring buffer's files: one per minute, a stream of records.
//!
//! ```text
//! header   "SDRXTSQ1" | version u16 | flags u16 | rate_hz u32 | radio u32 | start_us i64 | 4 reserved
//! record   tag u8 | len u32 | payload[len]
//!   FRAME  t_us i64 | n u32 | codec u8 | data      n complex samples from t_us on
//!   TUNE   t_us i64 | centre f64 | dial f64 | mode str | name str | gain f32
//!          (str = len u16 + UTF-8; gain = the front end's own gain in dB, NaN
//!          when it reports none, absent in files written before it existed)
//!   MARK   t_us i64 | open u8                                         the squelch opened/closed
//! ```
//!
//! All little-endian. A frame's samples are the front end's own: an RTL-SDR's
//! eight-bit pairs exactly as the dongle sent them (codec 1), or sixteen-bit
//! pairs for a front end whose samples are not on that grid (codec 2), each
//! compressed with deflate's Huffman stage alone. Measured on this station's
//! two dongles that keeps every bit and takes the files to 20-43 % of the raw
//! size; the dictionary stages of deflate only cost time on noise.
//!
//! Every frame is its own deflate stream, so any frame can be decoded without
//! the ones before it, and a file is read by walking the record headers — a
//! minute is about a thousand records. A file cut short by a crash or still
//! being written ends at the last whole record, which is where reading stops.
//!
//! Std and `miniz_oxide` only, so the format can be tested on its own.

use std::fs::{File, OpenOptions};
use std::io::{self, BufReader, BufWriter, Read, Write};
use std::path::{Path, PathBuf};

pub const MAGIC: &[u8; 8] = b"SDRXTSQ1";
pub const VERSION: u16 = 1;
pub const EXT: &str = "tsq";
pub const HEADER_LEN: u64 = 32;
/// The file the closed transmissions are listed in, one line each.
pub const MARKS_FILE: &str = "transmissions.tsv";

pub const TAG_FRAME: u8 = 1;
pub const TAG_TUNE: u8 = 2;
pub const TAG_MARK: u8 = 3;

/// Eight-bit unsigned pairs, the RTL-SDR's own.
pub const CODEC_U8: u8 = 1;
/// Sixteen-bit signed pairs, full scale ±32767.
pub const CODEC_I16: u8 = 2;

/// A frame's fixed fields: t_us, n, codec.
const FRAME_FIELDS: u32 = 8 + 4 + 1;

/// The value an RTL-SDR byte stands for, as the native driver converts it
/// (`sdroxide-rtlsdr`, `stream.rs`): 127.4 is the dongle's measured DC centre.
#[inline]
pub fn u8_to_f32(b: u8) -> f32 {
    (b as f32 - 127.4) * (1.0 / 128.0)
}

/// The byte a sample came from, when it came from one: `None` when `v` is not
/// exactly on the RTL-SDR grid (another front end, or the noise blanker).
#[inline]
pub fn f32_to_u8_exact(v: f32) -> Option<u8> {
    let b = (v * 128.0 + 127.4).round();
    if !(0.0..=255.0).contains(&b) {
        return None;
    }
    let b = b as u8;
    (u8_to_f32(b) == v).then_some(b)
}

#[inline]
pub fn f32_to_i16(v: f32) -> i16 {
    (v * 32767.0).round().clamp(-32767.0, 32767.0) as i16
}

/// The file header.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Header {
    pub rate_hz: u32,
    pub radio: u32,
    pub start_us: i64,
}

/// Where the receiver was tuned from `t_us` on.
#[derive(Debug, Clone, PartialEq)]
pub struct Tune {
    pub t_us: i64,
    pub center_hz: f64,
    /// Where the receiver listened. Under a satellite lock that is the dial
    /// plus the Doppler correction the DDC rides, so a pass plays back on the
    /// signal rather than on the published downlink it walks across.
    pub dial_hz: f64,
    /// The frequency the buffer's list names a transmission by, when it is not
    /// [`Tune::dial_hz`] — a satellite lock's published downlink. Not stored in
    /// the chunk: the reader leaves it `None`.
    pub list_hz: Option<f64>,
    /// The mode's label (`Mode::label`), empty when unknown.
    pub mode: String,
    /// The memory channel the radio was on, empty when none.
    pub name: String,
    /// The gain the front end reported (`IqSource::rx_gain_db`), which the
    /// S-meter takes off its reading: played back with it, the meter reads
    /// what it read on the air.
    pub gain_db: Option<f32>,
}

/// A frame as the reader finds it: where its data is, and the data itself
/// when it was asked for.
#[derive(Debug, Clone, PartialEq)]
pub struct Frame {
    pub t_us: i64,
    pub n: u32,
    pub codec: u8,
    pub data_at: u64,
    pub data_len: u32,
}

#[derive(Debug, Clone, PartialEq)]
pub enum Record {
    Frame(Frame),
    Tune(Tune),
    Mark { t_us: i64, open: bool },
    /// A record of a kind this build does not know: skipped.
    Other,
}

// ---------------------------------------------------------------- compression

/// Deflate with the Huffman stage only, raw (no zlib wrapper).
pub fn deflate_huffman(input: &[u8], out: &mut Vec<u8>) {
    use miniz_oxide::deflate::core::{
        CompressionStrategy, CompressorOxide, TDEFLFlush, TDEFLStatus, compress,
        create_comp_flags_from_zip_params,
    };
    let flags = create_comp_flags_from_zip_params(1, 0, CompressionStrategy::HuffmanOnly as i32);
    let mut comp = CompressorOxide::new(flags);
    out.clear();
    out.resize(input.len() + input.len() / 8 + 64, 0);
    let mut inp = input;
    let mut at = 0;
    loop {
        let (status, used, wrote) = compress(&mut comp, inp, &mut out[at..], TDEFLFlush::Finish);
        at += wrote;
        match status {
            TDEFLStatus::Done => break,
            TDEFLStatus::Okay => {
                inp = &inp[used.min(inp.len())..];
                if out.len() - at < 64 {
                    let grow = out.len();
                    out.resize(out.len() + grow, 0);
                }
            }
            // Cannot happen with a fresh compressor and room to write; fall
            // back to storing the bytes rather than losing them.
            _ => {
                out.clear();
                out.extend_from_slice(input);
                return;
            }
        }
    }
    out.truncate(at);
}

pub fn inflate(data: &[u8]) -> Option<Vec<u8>> {
    miniz_oxide::inflate::decompress_to_vec(data).ok()
}

// ---------------------------------------------------------------- time & names

/// Days since 1970-01-01 to (year, month, day), proleptic Gregorian.
pub fn civil_from_days(z: i64) -> (i64, u32, u32) {
    let z = z + 719_468;
    let era = z.div_euclid(146_097);
    let doe = z.rem_euclid(146_097);
    let yoe = (doe - doe / 1460 + doe / 36_524 - doe / 146_096) / 365;
    let y = yoe + era * 400;
    let doy = doe - (365 * yoe + yoe / 4 - yoe / 100);
    let mp = (5 * doy + 2) / 153;
    let d = (doy - (153 * mp + 2) / 5 + 1) as u32;
    let m = if mp < 10 { mp + 3 } else { mp - 9 } as u32;
    (if m <= 2 { y + 1 } else { y }, m, d)
}

/// (year, month, day) to days since 1970-01-01.
pub fn days_from_civil(y: i64, m: u32, d: u32) -> i64 {
    let y = if m <= 2 { y - 1 } else { y };
    let era = y.div_euclid(400);
    let yoe = y.rem_euclid(400);
    let mp = (m as i64 + 9) % 12;
    let doy = (153 * mp + 2) / 5 + d as i64 - 1;
    let doe = yoe * 365 + yoe / 4 - yoe / 100 + doy;
    era * 146_097 + doe - 719_468
}

pub const MINUTE_US: i64 = 60_000_000;

/// The minute `t_us` falls in, as its first microsecond.
pub fn minute_of(t_us: i64) -> i64 {
    t_us.div_euclid(MINUTE_US) * MINUTE_US
}

/// `YYYYMMDD-HHMM.tsq` (UTC) for the minute starting at `minute_us`, with
/// `_N` before the extension for a second file in the same minute.
pub fn chunk_name(minute_us: i64, suffix: u32) -> String {
    let secs = minute_us.div_euclid(1_000_000);
    let (y, mo, d) = civil_from_days(secs.div_euclid(86_400));
    let sod = secs.rem_euclid(86_400);
    let (h, mi) = (sod / 3600, sod % 3600 / 60);
    if suffix == 0 {
        format!("{y:04}{mo:02}{d:02}-{h:02}{mi:02}.{EXT}")
    } else {
        format!("{y:04}{mo:02}{d:02}-{h:02}{mi:02}_{suffix}.{EXT}")
    }
}

/// The minute and the suffix back out of a [`chunk_name`].
pub fn parse_chunk_name(name: &str) -> Option<(i64, u32)> {
    let stem = name.strip_suffix(&format!(".{EXT}"))?;
    let (base, suffix) = match stem.split_once('_') {
        Some((b, s)) => (b, s.parse().ok()?),
        None => (stem, 0),
    };
    let b = base.as_bytes();
    if b.len() != 13 || b[8] != b'-' || !b.iter().enumerate().all(|(i, c)| i == 8 || c.is_ascii_digit()) {
        return None;
    }
    let num = |r: std::ops::Range<usize>| base[r].parse::<i64>().ok();
    let (y, mo, d, h, mi) = (num(0..4)?, num(4..6)?, num(6..8)?, num(9..11)?, num(11..13)?);
    if !(1..=12).contains(&mo) || !(1..=31).contains(&d) || h > 23 || mi > 59 {
        return None;
    }
    let days = days_from_civil(y, mo as u32, d as u32);
    Some(((days * 86_400 + h * 3600 + mi * 60) * 1_000_000, suffix))
}

/// One file of the buffer, as the directory lists it.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Chunk {
    pub minute_us: i64,
    pub suffix: u32,
    pub path: PathBuf,
    pub len: u64,
}

/// The buffer's files, oldest first.
pub fn list_chunks(dir: &Path) -> Vec<Chunk> {
    let mut out = Vec::new();
    let Ok(rd) = std::fs::read_dir(dir) else { return out };
    for e in rd.flatten() {
        let name = e.file_name();
        let Some((minute_us, suffix)) = name.to_str().and_then(parse_chunk_name) else { continue };
        let len = e.metadata().map(|m| m.len()).unwrap_or(0);
        out.push(Chunk { minute_us, suffix, path: e.path(), len });
    }
    out.sort_by_key(|c| (c.minute_us, c.suffix));
    out
}

// ---------------------------------------------------------------- writing

fn put_str(b: &mut Vec<u8>, s: &str) {
    let s = &s.as_bytes()[..s.len().min(u16::MAX as usize)];
    b.extend_from_slice(&(s.len() as u16).to_le_bytes());
    b.extend_from_slice(s);
}

/// One minute's file being written.
pub struct ChunkWriter {
    file: BufWriter<File>,
    path: PathBuf,
    pub header: Header,
    bytes: u64,
    rec: Vec<u8>,
    comp: Vec<u8>,
    raw16: Vec<u8>,
}

impl ChunkWriter {
    /// Create `path` (which must not exist) and write its header.
    pub fn create(path: &Path, header: Header) -> io::Result<ChunkWriter> {
        let file = OpenOptions::new().write(true).create_new(true).open(path)?;
        let mut file = BufWriter::with_capacity(1 << 20, file);
        let mut h = Vec::with_capacity(HEADER_LEN as usize);
        h.extend_from_slice(MAGIC);
        h.extend_from_slice(&VERSION.to_le_bytes());
        h.extend_from_slice(&0u16.to_le_bytes());
        h.extend_from_slice(&header.rate_hz.to_le_bytes());
        h.extend_from_slice(&header.radio.to_le_bytes());
        h.extend_from_slice(&header.start_us.to_le_bytes());
        h.extend_from_slice(&[0u8; 4]);
        debug_assert_eq!(h.len() as u64, HEADER_LEN);
        file.write_all(&h)?;
        Ok(ChunkWriter {
            file,
            path: path.to_path_buf(),
            header,
            bytes: HEADER_LEN,
            rec: Vec::new(),
            comp: Vec::new(),
            raw16: Vec::new(),
        })
    }

    pub fn path(&self) -> &Path {
        &self.path
    }

    /// Bytes in the file so far, buffered ones included.
    pub fn bytes(&self) -> u64 {
        self.bytes
    }

    fn record(&mut self, tag: u8) -> io::Result<()> {
        let len = self.rec.len() as u32;
        self.file.write_all(&[tag])?;
        self.file.write_all(&len.to_le_bytes())?;
        self.file.write_all(&self.rec)?;
        self.bytes += 5 + len as u64;
        Ok(())
    }

    /// Eight-bit pairs, interleaved I, Q. Returns the compressed size.
    pub fn frame_u8(&mut self, t_us: i64, iq: &[u8]) -> io::Result<usize> {
        let mut comp = std::mem::take(&mut self.comp);
        deflate_huffman(iq, &mut comp);
        let r = self.frame(t_us, (iq.len() / 2) as u32, CODEC_U8, &comp);
        self.comp = comp;
        r
    }

    /// Sixteen-bit pairs, interleaved I, Q. Returns the compressed size.
    pub fn frame_i16(&mut self, t_us: i64, iq: &[i16]) -> io::Result<usize> {
        let mut raw = std::mem::take(&mut self.raw16);
        raw.clear();
        raw.reserve(iq.len() * 2);
        for v in iq {
            raw.extend_from_slice(&v.to_le_bytes());
        }
        let mut comp = std::mem::take(&mut self.comp);
        deflate_huffman(&raw, &mut comp);
        let r = self.frame(t_us, (iq.len() / 2) as u32, CODEC_I16, &comp);
        self.comp = comp;
        self.raw16 = raw;
        r
    }

    fn frame(&mut self, t_us: i64, n: u32, codec: u8, data: &[u8]) -> io::Result<usize> {
        self.rec.clear();
        self.rec.extend_from_slice(&t_us.to_le_bytes());
        self.rec.extend_from_slice(&n.to_le_bytes());
        self.rec.push(codec);
        self.rec.extend_from_slice(data);
        self.record(TAG_FRAME)?;
        Ok(data.len())
    }

    pub fn tune(&mut self, t: &Tune) -> io::Result<()> {
        self.rec.clear();
        self.rec.extend_from_slice(&t.t_us.to_le_bytes());
        self.rec.extend_from_slice(&t.center_hz.to_le_bytes());
        self.rec.extend_from_slice(&t.dial_hz.to_le_bytes());
        let mut b = std::mem::take(&mut self.rec);
        put_str(&mut b, &t.mode);
        put_str(&mut b, &t.name);
        b.extend_from_slice(&t.gain_db.unwrap_or(f32::NAN).to_le_bytes());
        self.rec = b;
        self.record(TAG_TUNE)
    }

    pub fn mark(&mut self, t_us: i64, open: bool) -> io::Result<()> {
        self.rec.clear();
        self.rec.extend_from_slice(&t_us.to_le_bytes());
        self.rec.push(open as u8);
        self.record(TAG_MARK)
    }

    /// Push what is buffered to the file, so a reader sees it.
    pub fn flush(&mut self) -> io::Result<()> {
        self.file.flush()
    }
}

// ---------------------------------------------------------------- reading

/// One minute's file being read — possibly while it is still being written.
pub struct ChunkReader {
    file: BufReader<File>,
    pub header: Header,
    /// Where the next record starts.
    pos: u64,
    /// Where the buffered reader logically is, so moving forward inside its
    /// buffer costs nothing.
    at: u64,
    /// The file's length when last asked; asked again only when a record
    /// seems to run past it.
    len_seen: u64,
}

fn le_i64(b: &[u8]) -> i64 {
    i64::from_le_bytes(b[..8].try_into().unwrap())
}
fn le_u32(b: &[u8]) -> u32 {
    u32::from_le_bytes(b[..4].try_into().unwrap())
}
fn le_f64(b: &[u8]) -> f64 {
    f64::from_le_bytes(b[..8].try_into().unwrap())
}

fn take_str(b: &[u8], at: &mut usize) -> Option<String> {
    let len = u16::from_le_bytes(b.get(*at..*at + 2)?.try_into().ok()?) as usize;
    *at += 2;
    let s = b.get(*at..*at + len)?;
    *at += len;
    Some(String::from_utf8_lossy(s).into_owned())
}

impl ChunkReader {
    pub fn open(path: &Path) -> io::Result<ChunkReader> {
        let mut file = BufReader::with_capacity(1 << 18, File::open(path)?);
        let mut h = [0u8; HEADER_LEN as usize];
        file.read_exact(&mut h)?;
        if &h[..8] != MAGIC {
            return Err(io::Error::new(io::ErrorKind::InvalidData, "not an I/Q buffer file"));
        }
        let header = Header {
            rate_hz: le_u32(&h[12..]),
            radio: le_u32(&h[16..]),
            start_us: le_i64(&h[20..]),
        };
        Ok(ChunkReader { file, header, pos: HEADER_LEN, at: HEADER_LEN, len_seen: 0 })
    }

    /// Whether the file reaches `end` — asking the file system only when the
    /// last answer was short of it.
    fn reaches(&mut self, end: u64) -> bool {
        if end > self.len_seen {
            self.len_seen = self.file.get_ref().metadata().map(|m| m.len()).unwrap_or(0);
        }
        end <= self.len_seen
    }

    fn goto(&mut self, p: u64) -> io::Result<()> {
        if p != self.at {
            self.file.seek_relative(p as i64 - self.at as i64)?;
            self.at = p;
        }
        Ok(())
    }

    fn read_into(&mut self, buf: &mut [u8]) -> io::Result<()> {
        self.file.read_exact(buf)?;
        self.at += buf.len() as u64;
        Ok(())
    }

    /// The next record, `None` at the end of what has been written so far —
    /// which, on a file still growing, is not necessarily its end: asking again
    /// later carries on from the same place. A frame's data is skipped, not
    /// read; [`Self::frame_data`] fetches it.
    pub fn next(&mut self) -> io::Result<Option<Record>> {
        if !self.reaches(self.pos + 5) {
            return Ok(None);
        }
        self.goto(self.pos)?;
        let mut h = [0u8; 5];
        self.read_into(&mut h)?;
        let tag = h[0];
        let len = le_u32(&h[1..]);
        let body_at = self.pos + 5;
        let end = body_at + len as u64;
        if !self.reaches(end) {
            // Half written: stay put, try again once there is more.
            return Ok(None);
        }
        let rec = match tag {
            TAG_FRAME if len >= FRAME_FIELDS => {
                let mut f = [0u8; FRAME_FIELDS as usize];
                self.read_into(&mut f)?;
                Record::Frame(Frame {
                    t_us: le_i64(&f),
                    n: le_u32(&f[8..]),
                    codec: f[12],
                    data_at: body_at + FRAME_FIELDS as u64,
                    data_len: len - FRAME_FIELDS,
                })
            }
            TAG_TUNE | TAG_MARK => {
                let mut b = vec![0u8; len as usize];
                self.read_into(&mut b)?;
                if tag == TAG_MARK && b.len() >= 9 {
                    Record::Mark { t_us: le_i64(&b), open: b[8] != 0 }
                } else if tag == TAG_TUNE && b.len() >= 24 {
                    let mut at = 24;
                    let mode = take_str(&b, &mut at).unwrap_or_default();
                    let name = take_str(&b, &mut at).unwrap_or_default();
                    let gain_db = b
                        .get(at..at + 4)
                        .map(|g| f32::from_le_bytes(g.try_into().unwrap()))
                        .filter(|g| g.is_finite());
                    Record::Tune(Tune {
                        t_us: le_i64(&b),
                        center_hz: le_f64(&b[8..]),
                        dial_hz: le_f64(&b[16..]),
                        list_hz: None,
                        mode,
                        name,
                        gain_db,
                    })
                } else {
                    Record::Other
                }
            }
            _ => Record::Other,
        };
        self.pos = end;
        Ok(Some(rec))
    }

    /// A frame's samples as f32 pairs, interleaved I, Q, into `out`.
    pub fn frame_data(&mut self, f: &Frame, out: &mut Vec<f32>) -> io::Result<()> {
        self.goto(f.data_at)?;
        let mut comp = vec![0u8; f.data_len as usize];
        self.read_into(&mut comp)?;
        let raw = inflate(&comp)
            .ok_or_else(|| io::Error::new(io::ErrorKind::InvalidData, "a frame would not decompress"))?;
        out.clear();
        match f.codec {
            CODEC_U8 => out.extend(raw.iter().map(|&b| u8_to_f32(b))),
            CODEC_I16 => out.extend(
                raw.chunks_exact(2)
                    .map(|c| i16::from_le_bytes([c[0], c[1]]) as f32 * (1.0 / 32767.0)),
            ),
            _ => return Err(io::Error::new(io::ErrorKind::InvalidData, "unknown sample format")),
        }
        out.truncate(f.n as usize * 2);
        out.resize(f.n as usize * 2, 0.0);
        Ok(())
    }
}

// ---------------------------------------------------------------- transmissions

/// One closed transmission from [`MARKS_FILE`].
#[derive(Debug, Clone, PartialEq)]
pub struct MarkLine {
    pub start_ms: i64,
    pub end_ms: i64,
    pub dial_hz: f64,
    pub name: String,
    /// Digital: "voice", or "data" when no speech was heard; analog: "speech",
    /// or "quiet" when the speech detector heard no voice. Empty when neither
    /// could say, and on lines written before it was kept.
    pub kind: String,
}

fn clean(s: &str) -> String {
    s.chars().map(|c| if c == '\t' || c == '\n' || c == '\r' { ' ' } else { c }).collect()
}

pub fn append_mark(dir: &Path, m: &MarkLine) -> io::Result<()> {
    let mut f = OpenOptions::new().create(true).append(true).open(dir.join(MARKS_FILE))?;
    if m.kind.is_empty() {
        writeln!(f, "{}\t{}\t{:.0}\t{}", m.start_ms, m.end_ms, m.dial_hz, clean(&m.name))
    } else {
        writeln!(f, "{}\t{}\t{:.0}\t{}\t{}", m.start_ms, m.end_ms, m.dial_hz, clean(&m.name), clean(&m.kind))
    }
}

pub fn parse_marks(text: &str) -> Vec<MarkLine> {
    text.lines()
        .filter_map(|l| {
            let mut it = l.splitn(5, '\t');
            Some(MarkLine {
                start_ms: it.next()?.parse().ok()?,
                end_ms: it.next()?.parse().ok()?,
                dial_hz: it.next()?.parse().ok()?,
                name: it.next().unwrap_or("").to_string(),
                kind: it.next().unwrap_or("").trim().to_string(),
            })
        })
        .collect()
}

pub fn read_marks(dir: &Path) -> Vec<MarkLine> {
    std::fs::read_to_string(dir.join(MARKS_FILE)).map(|t| parse_marks(&t)).unwrap_or_default()
}

/// Drop the transmissions that ended before `keep_from_ms`.
pub fn prune_marks(dir: &Path, keep_from_ms: i64) -> io::Result<()> {
    let path = dir.join(MARKS_FILE);
    let Ok(text) = std::fs::read_to_string(&path) else { return Ok(()) };
    let kept: Vec<&str> = text
        .lines()
        .filter(|l| l.split('\t').nth(1).and_then(|e| e.parse::<i64>().ok()).is_some_and(|e| e >= keep_from_ms))
        .collect();
    if kept.len() == text.lines().count() {
        return Ok(());
    }
    let tmp = dir.join(format!("{MARKS_FILE}.tmp"));
    let mut body = kept.join("\n");
    if !body.is_empty() {
        body.push('\n');
    }
    std::fs::write(&tmp, body)?;
    std::fs::rename(&tmp, &path)
}
