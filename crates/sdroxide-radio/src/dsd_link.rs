//! Digital voice on an FM channel, recognised and switched to by itself.
//!
//! The FM discriminator's raw output goes to a decoder on a thread of its own, so
//! that nothing it does can cost the receive loop a block. While the decoder finds a
//! digital signal the analog audio makes way for what it decodes; the moment it stops
//! finding one the channel is plain FM again. The operator never picks a mode.

use std::io::Write as _;
use std::path::PathBuf;
use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};
use std::sync::{Arc, Mutex};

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

#[derive(Default)]
struct Shared {
    digital: AtomicBool,
    /// The channel changed under the decoder: what it had proved no longer applies.
    forget: AtomicBool,
    freq_hz: AtomicU64,
    fifo: Mutex<VoiceFifo>,
    /// What to show the operator, when it has changed.
    label: Mutex<Option<Option<String>>>,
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
            self.scratch
                .iter()
                .map(|s| (s * INPUT_GAIN).clamp(-32767.0, 32767.0) as i16)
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
                Ok(()) | Err(TrySendError::Full(_)) => {}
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
    while let Ok(block) = rx.recv() {
        if shared.forget.swap(false, Ordering::Relaxed) {
            presence = Presence::default();
            held_a.clear();
            held_b.clear();
            carrier_samples = 0;
        }
        let carrier = block.iter().any(|s| *s != 0);
        carrier_samples = if carrier { carrier_samples + block.len() } else { 0 };
        a.clear();
        b.clear();
        let done = decoder.push(&block, &mut a, &mut b);
        let st = decoder.status();
        let digital = presence.update(block.len(), done.proofs);
        let was = shared.digital.swap(digital, Ordering::Relaxed);
        if digital != was && (digital || carrier) {
            let mhz = shared.freq_hz.load(Ordering::Relaxed) as f64 / 1e6;
            let ms = carrier_samples * 1000 / RATE_HZ as usize;
            let what = if digital { "proved" } else { "proof lost, carrier still on," };
            log_line(&dir, &format!("{mhz:.4} {what} {ms} ms into the carrier"));
        }
        if digital {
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
        let label = digital.then(|| label_for(&st, &shown));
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
