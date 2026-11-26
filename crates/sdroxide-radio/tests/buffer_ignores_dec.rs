//! The I/Q buffer keeps recording whatever DEC the view is on.
//!
//! SP9TKN, 2026-11-25: both radios were on DEC /4 (62.5 kS/s) from a restart,
//! and the buffer — fed from the view's decimated block, and refusing anything
//! at or under 96 kHz — stood still for a day and a quarter without a word. It
//! now takes the raw stream down to its own ~125 kS/s, as it always recorded.

use std::sync::Mutex;
use std::time::Duration;

use sdroxide_radio::{Complex32, EngineConfig, IqSource, Result, start_engine};
use sdroxide_types::DeviceCaps;

const RATE: f64 = 250_000.0;

struct Dongle {
    center: f64,
}

impl IqSource for Dongle {
    fn sample_rate(&self) -> f64 {
        RATE
    }
    fn center_hz(&self) -> f64 {
        self.center
    }
    fn set_center_hz(&mut self, hz: f64) -> Result<()> {
        self.center = hz;
        Ok(())
    }
    fn read(&mut self, buf: &mut [Complex32]) -> Result<usize> {
        // About real time: 1000 samples is 4 ms at 250 kS/s.
        let n = buf.len().min(1000);
        // What an RTL-SDR delivers: bytes, as the native driver converts them.
        let byte = |b: u8| (b as f32 - 127.4) * (1.0 / 128.0);
        for (i, s) in buf[..n].iter_mut().enumerate() {
            *s = Complex32::new(byte(124 + (i % 7) as u8), byte(125 + (i % 5) as u8));
        }
        std::thread::sleep(Duration::from_millis(4));
        Ok(n)
    }
    fn describe(&self) -> String {
        "a 250 kS/s dongle".into()
    }
}

fn caps() -> DeviceCaps {
    DeviceCaps {
        driver: "test".into(),
        label: "a dongle".into(),
        rx_channels: 1,
        tx_channels: 0,
        audio_mode: false,
        sample_rates: vec![RATE],
        freq_ranges_rx: vec![(24_000_000.0, 1_766_000_000.0)],
        ..DeviceCaps::default()
    }
}

static CONFIG_DIR: Mutex<()> = Mutex::new(());

/// Every frame's codec in a buffer file: 1 = the dongle's own bytes, 2 = 16-bit.
fn frame_codecs(path: &std::path::Path) -> Vec<u8> {
    let b = std::fs::read(path).unwrap_or_default();
    let mut out = Vec::new();
    let mut p = 32;
    while p + 5 <= b.len() {
        let tag = b[p];
        let len = u32::from_le_bytes([b[p + 1], b[p + 2], b[p + 3], b[p + 4]]) as usize;
        if tag == 1 && p + 5 + 13 <= b.len() {
            out.push(b[p + 5 + 12]);
        }
        p += 5 + len;
    }
    out
}

/// The rate in a buffer file's header (bytes 12..16, little-endian).
fn header_rate(path: &std::path::Path) -> Option<u32> {
    let b = std::fs::read(path).ok()?;
    (b.len() >= 16).then(|| u32::from_le_bytes([b[12], b[13], b[14], b[15]]))
}

#[test]
fn dec_four_does_not_stop_the_buffer() {
    let _dir = CONFIG_DIR.lock().unwrap_or_else(|e| e.into_inner());
    let root = std::env::temp_dir().join(format!("sdroxide-buf-dec-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&root);
    std::fs::create_dir_all(&root).unwrap();
    unsafe { std::env::set_var("SDROXIDE_CONFIG_DIR", &root) };
    let buf_dir = root.join("bufor");

    let store = sdroxide_config::Store::radio(0);
    let mut ts = sdroxide_types::TimeShiftConfig::default();
    ts.enabled = true;
    ts.dir = buf_dir.display().to_string();
    ts.hours = 1;
    store.save_timeshift_config(&ts).unwrap();
    // The view on DEC /4, as the operator left it.
    let mut s = store.load_session();
    s.decimation = 4;
    s.freq_hz = 145_500_000.0;
    store.save_session(&s).unwrap();

    let cfg = EngineConfig {
        tx_ham_only: false,
        remember_session: true,
        store: store.clone(),
        ..Default::default()
    };
    let mut h = start_engine(Box::new(Dongle { center: 145_500_000.0 }), caps(), cfg);
    std::thread::sleep(Duration::from_millis(2500));
    let thread = h.thread.take();
    drop(h.cmd_tx);
    if let Some(t) = thread {
        let _ = t.join();
    }

    let radio_dir = sdroxide_config::timeshift_radio_dir(&ts, 0);
    // The recorder's thread finishes its file on its own after the engine.
    let deadline = std::time::Instant::now() + Duration::from_secs(10);
    let mut rates = Vec::new();
    while std::time::Instant::now() < deadline {
        rates = std::fs::read_dir(&radio_dir)
            .map(|d| {
                d.filter_map(|e| e.ok())
                    .map(|e| e.path())
                    .filter(|p| p.extension().is_some_and(|x| x == "tsq"))
                    .filter_map(|p| header_rate(&p))
                    .collect::<Vec<_>>()
            })
            .unwrap_or_default();
        if !rates.is_empty() {
            break;
        }
        std::thread::sleep(Duration::from_millis(100));
    }
    assert!(
        !rates.is_empty(),
        "with the view on DEC /4 the buffer wrote nothing in {}",
        radio_dir.display()
    );
    assert!(
        rates.iter().all(|&r| r == 125_000),
        "the buffer should keep its own 125 kS/s whatever DEC is on; files say {rates:?}"
    );
    // And at the dongle's own 8 bits, as it always recorded: decimated samples
    // off that grid went to disk as 16-bit frames three times the size
    // (SP9TKN, 2026-11-26).
    let mut codecs: Vec<u8> = Vec::new();
    while std::time::Instant::now() < deadline + Duration::from_secs(5) {
        codecs = std::fs::read_dir(&radio_dir)
            .unwrap()
            .filter_map(|e| e.ok())
            .map(|e| e.path())
            .filter(|p| p.extension().is_some_and(|x| x == "tsq"))
            .flat_map(|p| frame_codecs(&p))
            .collect();
        if !codecs.is_empty() {
            break;
        }
        std::thread::sleep(Duration::from_millis(100));
    }
    assert!(!codecs.is_empty(), "no frames were written");
    assert!(
        codecs.iter().all(|&c| c == 1),
        "an 8-bit dongle's buffer must be written as 8-bit frames (codec 1); got {codecs:?}"
    );
    let _ = std::fs::remove_dir_all(&root);
}
