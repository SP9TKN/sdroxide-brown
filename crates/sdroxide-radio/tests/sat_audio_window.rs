//! A demod-audio rig's picture stands still through a satellite pass
//! (SP9TKN, 2026-11-13: "on the audio spectrum nothing should move with the
//! Doppler; by hand it should move; the Doppler correction of course has to
//! work").
//!
//! The correction rides the rig's VFO and keeps the signal on one audio tone,
//! so the window that audio is drawn in starts on the published dial — audio
//! 0 Hz — whatever the correction is, and moves when the dial is moved by hand.
//!
//! One test function on purpose: `SDROXIDE_CONFIG_DIR` is process-global.

use std::time::{Duration, Instant};

use sdroxide_radio::{Complex32, EngineConfig, IqSource, Result, start_engine};
use sdroxide_types::{Command, DeviceCaps, Mode, RadioEvent, RxId, SatLockConfig, Vfo};

const DOWNLINK: f64 = 437_550_000.0;

struct Silent;
impl IqSource for Silent {
    fn sample_rate(&self) -> f64 {
        48_000.0
    }
    fn center_hz(&self) -> f64 {
        DOWNLINK
    }
    fn set_center_hz(&mut self, _hz: f64) -> Result<()> {
        Ok(())
    }
    fn describe(&self) -> String {
        "silent".into()
    }
    fn read(&mut self, out: &mut [Complex32]) -> Result<usize> {
        std::thread::sleep(Duration::from_millis(5));
        let n = out.len().min(4096);
        out[..n].fill(Complex32::new(0.0, 0.0));
        Ok(n)
    }
}

/// The audio window's two edges, `(lo, hi)`, as the state publishes it.
fn window(s: &sdroxide_types::RadioState) -> (f64, f64) {
    (s.center_hz - s.sample_rate / 2.0, s.center_hz + s.sample_rate / 2.0)
}

/// Whether one edge of the window is on `dial` — audio 0 Hz on the dial.
fn starts_on(w: (f64, f64), dial: f64) -> bool {
    (w.0 - dial).abs() < 0.5 || (w.1 - dial).abs() < 0.5
}

#[test]
fn an_audio_rigs_window_stays_on_the_dial_under_a_satellite_lock() {
    let dir = std::env::temp_dir().join(format!("sdroxide-satwin-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).expect("scratch dir");
    // SAFETY: this is the only test in this binary; nothing races the setter.
    unsafe { std::env::set_var("SDROXIDE_CONFIG_DIR", &dir) };
    let caps = DeviceCaps { audio_mode: true, ..Default::default() };
    let mut h = start_engine(Box::new(Silent), caps, EngineConfig::default());
    h.cmd_tx.send(Command::SetVfo { vfo: Vfo::A, hz: DOWNLINK }).unwrap();
    // A mode lays the audio window out; the state before it still describes
    // the source's whole span, which is not what is under test.
    h.cmd_tx.send(Command::SetMode { rx: RxId::Main, mode: Mode::SstvFm }).unwrap();
    std::thread::sleep(Duration::from_millis(500));
    while h.event_rx.try_recv().is_ok() {}
    h.cmd_tx
        .send(Command::SetSatLock(Some(Box::new(SatLockConfig {
            norad_id: 25544,
            name: "ISS".into(),
            tle: Some((
                "1 25544U 98067A   26314.17503267  .00009346  00000+0  17575-3 0  9996".into(),
                "2 25544  51.6322 297.6644 0007292   8.9462 351.1656 15.49289712594382".into(),
            )),
            observer: Some((50.3125, 18.708333333333332)),
            downlink_hz: DOWNLINK,
            uplink: None,
            doppler: true,
            ctcss_hz: None,
            rotator: false,
        }))))
        .unwrap();

    // Through the lock's first couple of seconds, once the correction is being
    // applied: every frame of the audio, and every state describing it, starts
    // on the published dial — while the correction itself is far from zero.
    let mut doppler: f64 = 0.0;
    let (mut states, mut frames) = (0, 0);
    let deadline = Instant::now() + Duration::from_millis(2_500);
    while Instant::now() < deadline {
        while let Ok(ev) = h.event_rx.try_recv() {
            match ev {
                RadioEvent::SatTrack(Some(t)) if t.corrections_active => {
                    doppler = doppler.max(t.doppler_rx_hz.abs());
                }
                RadioEvent::State(s) if doppler > 0.0 && s.sample_rate > 0.0 => {
                    states += 1;
                    let w = window(&s);
                    assert!(
                        starts_on(w, DOWNLINK),
                        "the state's audio window {w:?} moved off the dial {DOWNLINK} with the Doppler"
                    );
                }
                _ => {}
            }
        }
        if h.spectrum_out.update() && doppler > 0.0 {
            let f = h.spectrum_out.output_buffer();
            frames += 1;
            let w = (f.center_hz - f.span_hz / 2.0, f.center_hz + f.span_hz / 2.0);
            assert!(
                starts_on(w, DOWNLINK),
                "the audio frame {w:?} moved off the dial {DOWNLINK} with the Doppler ({doppler:.0} Hz)"
            );
        }
        std::thread::sleep(Duration::from_millis(10));
    }
    eprintln!(
        "frames checked: {frames}, states checked: {states}, largest correction applied: {doppler:.0} Hz"
    );
    assert!(doppler > 0.0, "the lock applied no correction, so nothing was tested");
    assert!(frames > 0, "no audio frame published under the lock");

    // A hand on the dial still moves the picture: after the lock, a tune.
    h.cmd_tx.send(Command::SetSatLock(None)).unwrap();
    std::thread::sleep(Duration::from_millis(300));
    let tuned = DOWNLINK + 5_000.0;
    h.cmd_tx.send(Command::SetVfo { vfo: Vfo::A, hz: tuned }).unwrap();
    let mut moved = false;
    let deadline = Instant::now() + Duration::from_millis(1_500);
    while Instant::now() < deadline && !moved {
        while h.event_rx.try_recv().is_ok() {}
        if h.spectrum_out.update() {
            let f = h.spectrum_out.output_buffer();
            moved = starts_on((f.center_hz - f.span_hz / 2.0, f.center_hz + f.span_hz / 2.0), tuned);
        }
        std::thread::sleep(Duration::from_millis(10));
    }
    assert!(moved, "a tune by hand did not move the audio window to the new dial");

    drop(h.cmd_tx);
    let _ = std::fs::remove_dir_all(&dir);
}
