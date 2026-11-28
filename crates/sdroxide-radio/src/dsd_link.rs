//! Digital voice on an FM channel, recognised and switched to by itself.
//!
//! The FM discriminator's raw output goes to a decoder on a thread of its own, so
//! that nothing it does can cost the receive loop a block. While the decoder finds a
//! digital signal the analog audio makes way for what it decodes; the moment it stops
//! finding one the channel is plain FM again. The operator never picks a mode.

use std::collections::HashMap;
use std::io::Write as _;
use std::path::PathBuf;
use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};
use std::sync::{Arc, Mutex};
use std::time::{Duration, SystemTime};

use crossbeam_channel::{Sender, TrySendError, bounded};
use sdroxide_dsd::{Presence, RATE_HZ, Receiver, Status};
use sdroxide_dsp::MonoResampler;

use crate::dsd_switch::VoiceFifo;

/// Discriminator units (1.0 is 5 kHz of deviation) to the decoder's samples. Puts the
/// outer symbols of a 4FSK signal, at 1944 Hz, about where the decoder's own reference
/// recordings have them.
const INPUT_GAIN: f32 = 38_000.0;
/// Zero samples sent after the squelch shuts: enough for the decoder to time out (it
/// counts 960), after which it is left idle.
const SHUT_ZEROS: usize = 1_200;
/// Blocks queued for the decoder before the newest are dropped.
const QUEUE_BLOCKS: usize = 64;
/// The start of every carrier the decoder is not given (zeros instead): the squelch opens on
/// a burst of full-scale noise there, and a chance sync in it put DSDcc into another system's
/// frame for the rest of the carrier. Two SM GLI carriers that gave no proof in 6 s live and
/// offline proved DMR within 0.08 s with their first 50 ms left out.
const CARRIER_SKIP: usize = RATE_HZ as usize / 20;
/// A decoder that has followed a carrier this long without a single proof, on a channel that
/// should be digital, went wrong somewhere: it is replaced by a fresh one, once per such gap.
const RESTART_AFTER: usize = RATE_HZ as usize;
/// Digital this long within one carrier makes a frequency known to be digital: a call,
/// not a chance proof on an analog channel (those give the decoder's own second at most)...
const KNOWN_AFTER: usize = 2 * RATE_HZ as usize;
/// ...for this long after it was last heard so, kept across restarts in `KNOWN_FILE`.
const KNOWN_FOR: Duration = Duration::from_secs(24 * 3600);
/// How often a known channel's time is written down again while it keeps being heard.
const KNOWN_REFRESH: Duration = Duration::from_secs(600);
/// A carrier on a known channel with no trace of digital yet gets its analog audio after this
/// long. A data burst or the start of a call the decoder has not caught up with used to hand
/// the carrier to analog after a second or so, and the buzz played to its end.
const KNOWN_CAP: usize = 3 * RATE_HZ as usize;
/// A carrier proved digital for `KNOWN_AFTER` rides out any gap without proof shorter than this:
/// a station does not turn analog mid-over, and a fade or an encrypted stretch let the buzz in
/// mid-call after `KNOWN_CAP`. Also how long a known channel runs with no proof at all before
/// it is taken for analog after all and forgotten.
const KNOWN_FORGET: usize = 10 * RATE_HZ as usize;
/// The known channels, next to `dsd-log.txt`: one `<Hz> <unix seconds>` a line.
const KNOWN_FILE: &str = "dsd-known.txt";

/// How much decoded speech makes a digital carrier one "with voice" in the buffer's list, when the
/// decoder has not read who is talking (that alone makes it one): half a second of 20 ms frames
/// with sound in them. One loud sample used to be enough, so a two-second
/// data burst the vocoder turned a frame or two of into noise was listed as a call, and the option
/// that hides transmissions without speech left it on screen (SP9TKN, 2026-11-20: short DMR
/// transmissions without voice still in the buffer).
const VOICE_MIN_MS: usize = 500;
/// One 20 ms frame of the decoder's audio, which comes back at [`RATE_HZ`].
const VOICE_FRAME: usize = RATE_HZ as usize / 50;

/// A carrier with talkers read is listed as a call only from this long on, unless enough of it
/// came through as sound.
const LISTED_PARTIES_MIN_MS: usize = 3000;

/// Whether the buffer's list calls this digital carrier one "with voice": half a second of
/// decoded sound, or talkers read on a carrier of at least [`LISTED_PARTIES_MIN_MS`]. The short
/// SM GLI transmissions with talkers but no sound (1.8-2.0 s, 0-200 ms of it) are call setups,
/// not calls (SP9TKN, 2026-11-28); a real call that came through with only a quarter of a second
/// of clear audio was twelve seconds long (2026-11-20).
fn listed_as_voice(voiced_ms: usize, parties: bool, carrier_ms: usize) -> bool {
    voiced_ms >= VOICE_MIN_MS || (parties && carrier_ms >= LISTED_PARTIES_MIN_MS)
}

/// Milliseconds of decoded audio in `s` that have sound in them, frame by frame.
fn voiced_ms(s: &[i16]) -> usize {
    s.chunks(VOICE_FRAME)
        .filter(|f| f.iter().any(|v| v.unsigned_abs() > 300))
        .map(|f| f.len() * 1000 / RATE_HZ as usize)
        .sum()
}

fn load_known(dir: &Option<PathBuf>) -> HashMap<u64, SystemTime> {
    let Some(d) = dir else { return HashMap::new() };
    let Ok(text) = std::fs::read_to_string(d.join(KNOWN_FILE)) else { return HashMap::new() };
    text.lines()
        .filter_map(|l| {
            let mut f = l.split_whitespace();
            let hz = f.next()?.parse().ok()?;
            let secs: u64 = f.next()?.parse().ok()?;
            Some((hz, SystemTime::UNIX_EPOCH + Duration::from_secs(secs)))
        })
        .filter(|(_, t)| t.elapsed().is_ok_and(|e| e < KNOWN_FOR))
        .collect()
}

fn save_known(dir: &Option<PathBuf>, known: &HashMap<u64, SystemTime>) {
    let Some(d) = dir else { return };
    let text: String = known
        .iter()
        .map(|(hz, t)| format!("{hz} {}\n", t.duration_since(SystemTime::UNIX_EPOCH).map_or(0, |d| d.as_secs())))
        .collect();
    let _ = std::fs::write(d.join(KNOWN_FILE), text);
}

#[derive(Default)]
struct Shared {
    digital: AtomicBool,
    /// The channel changed under the decoder: what it had proved no longer applies.
    forget: AtomicBool,
    freq_hz: AtomicU64,
    fifo: Mutex<VoiceFifo>,
    /// What to show the operator, when it has changed.
    label: Mutex<Option<Option<String>>>,
    /// Blocks dropped because the decoder's queue was full, for the log.
    dropped: AtomicU64,
    /// This carrier (the last one, once it has gone) was proved digital...
    carrier_proved: AtomicBool,
    /// ...and speech came out of the decoder during it (what the buffer's list shows, see
    /// [`listed_as_voice`])...
    carrier_speech: AtomicBool,
    /// ...or at least a call is under way: talkers read, or speech. What the scanner holds on.
    carrier_call: AtomicBool,
    /// When this carrier was proved digital, on [`mono_ms`]'s clock; 0 = not (yet).
    proved_at: AtomicU64,
    /// When speech last came out of the decoder on this carrier; 0 = none yet.
    voice_at: AtomicU64,
}

/// Milliseconds since this process first asked, never 0: a clock both the decoder
/// thread and the engine read, for "how long ago" without passing an `Instant`.
fn mono_ms() -> u64 {
    static START: std::sync::OnceLock<std::time::Instant> = std::sync::OnceLock::new();
    START.get_or_init(std::time::Instant::now).elapsed().as_millis() as u64 + 1
}

pub(crate) struct DsdLink {
    enabled: bool,
    dir: Option<PathBuf>,
    tx: Option<Sender<Vec<i16>>>,
    shared: Arc<Shared>,
    resampler: Option<MonoResampler>,
    rate: f64,
    scratch: Vec<f32>,
    zeros_left: usize,
    /// Samples of the current carrier's start still to be left out (`CARRIER_SKIP`).
    skip_left: usize,
    dump: Option<std::fs::File>,
    dump_dir: Option<PathBuf>,
    was_carrier: bool,
}

impl DsdLink {
    /// `dir` is where the status and log files go: this radio's config directory.
    pub(crate) fn new(dir: Option<PathBuf>) -> Self {
        DsdLink {
            enabled: std::env::var("SDROXIDE_DSD").map_or(true, |v| v != "off"),
            dir,
            tx: None,
            shared: Arc::default(),
            resampler: None,
            rate: 0.0,
            scratch: Vec::new(),
            zeros_left: 0,
            skip_left: 0,
            dump: None,
            dump_dir: std::env::var_os("SDROXIDE_DSD_DUMP").map(PathBuf::from),
            was_carrier: false,
        }
    }

    fn worker(&mut self) -> Option<&Sender<Vec<i16>>> {
        if self.tx.is_none() {
            let (tx, rx) = bounded::<Vec<i16>>(QUEUE_BLOCKS);
            let shared = self.shared.clone();
            let dir = self.dir.clone();
            let started = std::thread::Builder::new()
                .name("dsd".into())
                .spawn(move || decode_loop(rx, shared, dir));
            match started {
                Ok(_) => self.tx = Some(tx),
                Err(e) => {
                    tracing::warn!("digital voice decoder could not start: {e}");
                    self.enabled = false;
                }
            }
        }
        self.tx.as_ref()
    }

    /// One block of an FM channel's discriminator output at `rate`. `carrier` is
    /// whether the squelch has something to listen to.
    pub(crate) fn feed(&mut self, disc: &[f32], rate: f64, carrier: bool, freq_hz: f64) {
        if !self.enabled {
            return;
        }
        if self.shared.freq_hz.swap(freq_hz as u64, Ordering::Relaxed) != freq_hz as u64 {
            self.forget();
        }
        if carrier != self.was_carrier {
            self.was_carrier = carrier;
            self.start_or_stop_dump(carrier, freq_hz);
            if carrier {
                self.skip_left = CARRIER_SKIP;
            }
        }
        // Fed on past the squelch while the channel still counts as digital: time on
        // this side is the only clock the switch has for letting go of it.
        if !carrier && self.zeros_left == 0 && !self.digital() {
            return;
        }
        if rate != self.rate {
            self.rate = rate;
            self.resampler = MonoResampler::new(rate, RATE_HZ as f64);
        }
        self.scratch.clear();
        match self.resampler.as_mut() {
            Some(r) => r.push(disc, &mut self.scratch),
            None => self.scratch.extend_from_slice(disc),
        }
        let block: Vec<i16> = if carrier {
            self.zeros_left = SHUT_ZEROS;
            let skip = self.skip_left.min(self.scratch.len());
            self.skip_left -= skip;
            self.scratch
                .iter()
                .enumerate()
                .map(|(i, s)| if i < skip { 0 } else { (s * INPUT_GAIN).clamp(-32767.0, 32767.0) as i16 })
                .collect()
        } else {
            self.zeros_left = self.zeros_left.saturating_sub(self.scratch.len());
            vec![0; self.scratch.len()]
        };
        if carrier && let Some(f) = self.dump.as_mut() {
            let bytes: Vec<u8> = block.iter().flat_map(|s| s.to_le_bytes()).collect();
            let _ = f.write_all(&bytes);
        }
        if let Some(tx) = self.worker() {
            match tx.try_send(block) {
                Ok(()) => {}
                Err(TrySendError::Full(_)) => {
                    self.shared.dropped.fetch_add(1, Ordering::Relaxed);
                }
                Err(TrySendError::Disconnected(_)) => self.enabled = false,
            }
        }
    }

    /// The channel is no longer FM, or the receiver is transmitting: nothing is being
    /// fed, so nothing would ever say that the digital signal has gone.
    pub(crate) fn idle(&mut self) {
        self.forget();
        self.was_carrier = false;
        self.dump = None;
        self.zeros_left = 0;
    }

    fn forget(&self) {
        self.shared.forget.store(true, Ordering::Relaxed);
        if self.shared.digital.swap(false, Ordering::Relaxed) {
            if let Ok(mut f) = self.shared.fifo.lock() {
                f.clear();
            }
            if let Ok(mut l) = self.shared.label.lock() {
                *l = Some(None);
            }
        }
    }

    /// A recording of what the decoder is fed, one file per carrier, for judging the
    /// decoder afterwards. Only when `SDROXIDE_DSD_DUMP` names a directory.
    fn start_or_stop_dump(&mut self, carrier: bool, freq_hz: f64) {
        let Some(dir) = self.dump_dir.as_ref() else { return };
        self.dump = None;
        if carrier {
            let secs = std::time::SystemTime::now()
                .duration_since(std::time::UNIX_EPOCH)
                .map_or(0, |d| d.as_secs());
            let name = format!("{secs}-{:.4}.dis", freq_hz / 1e6);
            self.dump = std::fs::File::create(dir.join(name)).ok();
        }
    }

    /// Whether a decoder is there to make the analog audio worth holding back for.
    pub(crate) fn decoding(&self) -> bool {
        self.enabled && cfg!(feature = "dsd-native")
    }

    /// Whether the channel is digital right now, so the analog audio should make way.
    pub(crate) fn digital(&self) -> bool {
        self.enabled && self.shared.digital.load(Ordering::Relaxed)
    }

    /// `n` samples of decoded speech at the decoder's rate, silence included.
    pub(crate) fn take_audio(&self, n: usize, out: &mut Vec<f32>) {
        match self.shared.fifo.try_lock() {
            Ok(mut f) => f.pop(n, out),
            Err(_) => out.resize(out.len() + n, 0.0),
        }
    }

    /// How long ago the carrier on now was proved digital, in milliseconds.
    pub(crate) fn proved_for_ms(&self) -> Option<u64> {
        let at = self.shared.proved_at.load(Ordering::Relaxed);
        (self.enabled && at != 0).then(|| mono_ms().saturating_sub(at))
    }

    /// How long ago speech last came out of the decoder on this carrier, in
    /// milliseconds; `None` while there has been none.
    pub(crate) fn speech_ago_ms(&self) -> Option<u64> {
        let at = self.shared.voice_at.load(Ordering::Relaxed);
        (self.enabled && at != 0).then(|| mono_ms().saturating_sub(at))
    }

    /// What the decoder made of the carrier that is on or has just gone: `None`
    /// when it never proved it digital, else whether it heard speech in it.
    pub(crate) fn heard_speech(&self) -> Option<bool> {
        (self.enabled && self.shared.carrier_proved.load(Ordering::Relaxed))
            .then(|| self.shared.carrier_speech.load(Ordering::Relaxed))
    }

    /// What to show the operator, when that has changed since the last call.
    pub(crate) fn take_label(&self) -> Option<Option<String>> {
        self.shared.label.try_lock().ok()?.take()
    }
}

fn decode_loop(rx: crossbeam_channel::Receiver<Vec<i16>>, shared: Arc<Shared>, dir: Option<PathBuf>) {
    let mut decoder = Receiver::new();
    let mut presence = Presence::default();
    let (mut a, mut b) = (Vec::new(), Vec::new());
    // Speech decoded before the signal is proved digital, so the proof costs no words.
    let (mut held_a, mut held_b) = (Vec::new(), Vec::new());
    let mut shown: Option<String> = None;
    // How long the carrier had been on, for the two ways a digital signal's buzz
    // gets past the analog hold: proved later than the hold lasts, or the proof
    // lost with the carrier still there.
    let mut carrier_samples = 0usize;
    // Samples since this carrier last earned a proof point, or since it began.
    let mut quiet = 0usize;
    // This carrier's proved digital time, and whether it was proved at all.
    let mut digital_samples = 0usize;
    let mut proved_here = false;
    // Frequencies that carried a digital call lately, and whether this carrier
    // began on one.
    let mut known = load_known(&dir);
    let mut start_known = false;
    let mut dropped_logged = 0u64;
    let mut since_drop_log = usize::MAX;
    let mut restarted_in_gap = false;
    // The system this carrier was first proved as. A carrier does not change system, so a
    // later proof of another one (a chance NXDN on a DMR repeater) does not change the label.
    let mut carrier_system: Option<&'static str> = None;
    // This carrier's decoded speech so far, in milliseconds (see `VOICE_MIN_MS`).
    let mut voiced = 0usize;
    while let Ok(block) = rx.recv() {
        if shared.forget.swap(false, Ordering::Relaxed) {
            presence = Presence::default();
            held_a.clear();
            held_b.clear();
            carrier_samples = 0;
            // A fresh decoder for every channel. The old one carried the last channel's state
            // over: a scanner hop from a busy channel feeds no closing zeros, so it went on
            // inside whatever frame it had half-found there (analog taken for D-Star or NXDN)
            // with that channel's levels. Recorded SM GLI data bursts prove DMR within 0.15 s
            // to a fresh decoder, while live the same bursts went 3 s without a proof and the
            // known-channel hold then let their buzz through.
            decoder = Receiver::new();
        }
        // At most one line in ten seconds, however long the queue stays full.
        since_drop_log = since_drop_log.saturating_add(block.len());
        let dropped = shared.dropped.load(Ordering::Relaxed);
        if dropped != dropped_logged && since_drop_log >= 10 * RATE_HZ as usize {
            log_line(&dir, &format!("decoder queue full: {} blocks dropped so far", dropped));
            dropped_logged = dropped;
            since_drop_log = 0;
        }
        let carrier = block.iter().any(|s| *s != 0);
        carrier_samples = if carrier { carrier_samples + block.len() } else { 0 };
        let freq = shared.freq_hz.load(Ordering::Relaxed);
        if carrier && carrier_samples == block.len() {
            quiet = 0;
            digital_samples = 0;
            proved_here = false;
            shared.carrier_proved.store(false, Ordering::Relaxed);
            shared.carrier_speech.store(false, Ordering::Relaxed);
            shared.carrier_call.store(false, Ordering::Relaxed);
            shared.proved_at.store(0, Ordering::Relaxed);
            shared.voice_at.store(0, Ordering::Relaxed);
            carrier_system = None;
            voiced = 0;
            start_known = known.get(&freq).is_some_and(|t| t.elapsed().is_ok_and(|e| e < KNOWN_FOR));
        } else if !carrier {
            start_known = false;
            proved_here = false;
            carrier_system = None;
        }
        a.clear();
        b.clear();
        let done = decoder.push(&block, &mut a, &mut b);
        let st = decoder.status();
        let gap = quiet;
        quiet = if done.proofs > 0 { 0 } else { quiet + block.len() };
        let proved = presence.update(block.len(), done.proofs);
        proved_here |= proved && carrier;
        if proved_here {
            shared.carrier_proved.store(true, Ordering::Relaxed);
            let _ = shared.proved_at.compare_exchange(0, mono_ms(), Ordering::Relaxed, Ordering::Relaxed);
        }
        if proved && carrier && carrier_system.is_none() {
            carrier_system = st.system;
        }
        let mhz = freq as f64 / 1e6;
        // A second of carrier without a proof where digital is expected: the decoder is stuck
        // in a wrong frame (offline, a fresh one finds these signals at once), so it goes.
        if done.proofs > 0 || !carrier {
            restarted_in_gap = false;
        } else if (start_known || proved_here) && quiet >= RESTART_AFTER && !restarted_in_gap {
            decoder = Receiver::new();
            restarted_in_gap = true;
            log_line(&dir, &format!("{mhz:.4} decoder restarted after {} ms without proof", quiet * 1000 / RATE_HZ as usize));
        }
        // A known channel with no proof at all for so long is analog after all.
        if carrier && start_known && !proved_here && quiet >= KNOWN_FORGET {
            start_known = false;
            if known.remove(&freq).is_some() {
                save_known(&dir, &known);
                log_line(&dir, &format!("{mhz:.4} no proof in {} s of carrier: analog, no longer known digital", KNOWN_FORGET / RATE_HZ as usize));
            }
        }
        // A carrier proved for a while stays digital (speech or silence) through gaps short of
        // KNOWN_FORGET; one on a known channel with no such trace through KNOWN_CAP; any other
        // goes to analog as soon as the decoder's own proof runs out.
        let hold = if digital_samples >= KNOWN_AFTER {
            KNOWN_FORGET
        } else if start_known {
            KNOWN_CAP
        } else {
            0
        };
        let digital = proved || (carrier && quiet < hold);
        let was = shared.digital.swap(digital, Ordering::Relaxed);
        // Only proved time counts: a chance proof held on by the hold is not a call.
        if proved && carrier {
            digital_samples += block.len();
            let stale = known.get(&freq).is_none_or(|t| t.elapsed().map_or(true, |e| e >= KNOWN_REFRESH));
            if digital_samples >= KNOWN_AFTER && stale {
                known.insert(freq, SystemTime::now());
                save_known(&dir, &known);
            }
        }
        let ms = carrier_samples * 1000 / RATE_HZ as usize;
        if digital != was && (digital || carrier) {
            let what = if !digital {
                "proof lost, carrier still on,"
            } else if proved {
                "proved"
            } else {
                "known digital, held from"
            };
            log_line(&dir, &format!("{mhz:.4} {what} {ms} ms into the carrier"));
        } else if digital && done.proofs > 0 && gap >= RATE_HZ as usize {
            let gap_ms = gap * 1000 / RATE_HZ as usize;
            log_line(&dir, &format!("{mhz:.4} held through {gap_ms} ms without proof, {ms} ms into the carrier"));
        }
        if digital {
            // Speech, not the decoder's silence or a stray frame: data and control bursts give
            // none at all, and a frame or two of vocoded noise falls short of `VOICE_MIN_MS`.
            if proved_here {
                let now_voiced = voiced_ms(&held_a) + voiced_ms(&held_b) + voiced_ms(&a) + voiced_ms(&b);
                voiced += now_voiced;
                if now_voiced > 0 && shared.carrier_call.load(Ordering::Relaxed) {
                    shared.voice_at.store(mono_ms(), Ordering::Relaxed);
                }
                // A call whose parties the decoder read is a call, however little of it came
                // through as sound: all fifteen real SM GLI calls measured named their talker,
                // one of them with only a quarter of a second of clear audio; none of forty short
                // bursts did (2026-11-20).
                if (voiced >= VOICE_MIN_MS || !st.parties.is_empty())
                    && !shared.carrier_call.swap(true, Ordering::Relaxed)
                {
                    // The call starts here for the scanner's "after the talk" clock.
                    shared.voice_at.store(mono_ms(), Ordering::Relaxed);
                }
                let carrier_ms = carrier_samples * 1000 / RATE_HZ as usize;
                if listed_as_voice(voiced, !st.parties.is_empty(), carrier_ms) {
                    shared.carrier_speech.store(true, Ordering::Relaxed);
                }
            }
            if let Ok(mut f) = shared.fifo.lock() {
                f.push(&held_a, &held_b);
                f.push(&a, &b);
            }
            held_a.clear();
            held_b.clear();
        } else {
            if was && let Ok(mut f) = shared.fifo.lock() {
                f.clear();
            }
            if done.in_frame == 0 && a.is_empty() && b.is_empty() {
                held_a.clear();
                held_b.clear();
            } else {
                held_a.extend_from_slice(&a);
                held_b.extend_from_slice(&b);
                // Plain FM can keep a chance frame going for a long time, and the queue
                // takes no more than this anyway.
                for held in [&mut held_a, &mut held_b] {
                    let over = held.len().saturating_sub(RATE_HZ as usize);
                    held.drain(..over);
                }
            }
        }
        // Not before the proof: a known channel waiting for it would show whatever the
        // decoder half-sees meanwhile.
        let label = (digital && proved_here).then(|| match (carrier_system, st.system) {
            (Some(was), Some(now)) if was != now => shown.clone().unwrap_or_else(|| was.to_string()),
            _ => label_for(&st, &shown),
        });
        if label != shown {
            if let Some(text) = &label {
                let mhz = shared.freq_hz.load(Ordering::Relaxed) as f64 / 1e6;
                log_line(&dir, &format!("{mhz:.4} {text}"));
            }
            write_status(&dir, label.as_deref().unwrap_or(""));
            if let Ok(mut l) = shared.label.lock() {
                *l = Some(label.clone());
            }
            shown = label;
        }
    }
    shared.digital.store(false, Ordering::Relaxed);
}

/// "DMR 2601234 > TG 260". The system and parties stick for the rest of the call: the
/// decoder forgets them between frames, and the label should not flicker with it.
fn label_for(st: &Status, shown: &Option<String>) -> String {
    match (st.system, st.parties.is_empty()) {
        (Some(sys), false) => format!("{sys} {}", st.parties),
        (Some(sys), true) => match shown {
            Some(s) if s.starts_with(sys) => s.clone(),
            _ => sys.to_string(),
        },
        (None, _) => shown.clone().unwrap_or_else(|| "?".to_string()),
    }
}

/// One line for whatever else wants to know, such as the CYD panel's server.
fn write_status(dir: &Option<PathBuf>, text: &str) {
    if let Some(d) = dir {
        let _ = std::fs::create_dir_all(d);
        let tmp = d.join("dsd-status.tmp");
        if std::fs::write(&tmp, text).is_ok() {
            let _ = std::fs::rename(&tmp, d.join("dsd-status.txt"));
        }
    }
}

/// A history of what was heard, in UTC, for anyone asking afterwards what it was.
fn log_line(dir: &Option<PathBuf>, text: &str) {
    tracing::info!("digital voice: {text}");
    let Some(d) = dir else { return };
    let secs = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .map_or(0, |d| d.as_secs());
    let (h, m, s) = ((secs / 3600) % 24, (secs / 60) % 60, secs % 60);
    let days = secs / 86_400;
    if let Ok(mut f) = std::fs::OpenOptions::new().create(true).append(true).open(d.join("dsd-log.txt")) {
        let _ = writeln!(f, "dzien {days} {h:02}:{m:02}:{s:02} UTC {text}");
    }
}

#[cfg(test)]
mod voice_tests {
    use super::{RATE_HZ, VOICE_MIN_MS, listed_as_voice, voiced_ms};

    fn tone(ms: usize, level: i16) -> Vec<i16> {
        (0..ms * RATE_HZ as usize / 1000).map(|i| if i % 2 == 0 { level } else { -level }).collect()
    }

    /// A frame or two of noise is not a call; half a second of sound is (SP9TKN, 2026-11-20).
    #[test]
    fn half_a_second_of_decoded_sound_makes_a_call_and_a_stray_frame_does_not() {
        assert_eq!(voiced_ms(&tone(1000, 0)), 0, "the decoder's silence is not speech");
        assert_eq!(voiced_ms(&tone(1000, 200)), 0, "under the threshold is not speech");
        let mut one = tone(1000, 0);
        one[500] = 2000;
        assert_eq!(voiced_ms(&one), 20, "one loud sample is one frame, not a call");
        assert!(voiced_ms(&tone(300, 2000)) < VOICE_MIN_MS);
        assert!(voiced_ms(&tone(600, 2000)) >= VOICE_MIN_MS);
    }

    /// Measured on the buffer, 2026-11-28: SM GLI call setups with talkers but no sound are not
    /// listed as calls; real calls are, a long one with very little clear audio too.
    #[test]
    fn a_call_setup_without_sound_is_not_listed_as_a_call() {
        assert!(!listed_as_voice(0, true, 1900), "talkers, no sound, 1.9 s");
        assert!(!listed_as_voice(200, true, 1900), "talkers, 200 ms of sound, 1.9 s");
        assert!(listed_as_voice(260, true, 12_000), "a real call, little clear audio, 12 s");
        assert!(listed_as_voice(5580, true, 12_200), "a real call");
        assert!(listed_as_voice(600, false, 1500), "half a second of sound is speech");
        assert!(!listed_as_voice(0, false, 30_000), "a long data carrier");
    }
}
