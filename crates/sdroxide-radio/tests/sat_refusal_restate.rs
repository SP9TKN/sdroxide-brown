//! A tune refused under a satellite lock is answered twice (SP9TKN,
//! 2026-11-11: dragging the IC-7100's spectrum under the lock left the readout
//! and the view on the dragged frequency until the wheel was turned).
//!
//! The screen holds a dial it sent for half a second against a snapshot that
//! disagrees (`DIAL_HOLD_S`) and takes the engine's dial only from the next
//! snapshot after that. The refusal's own snapshot lands inside the hold, so
//! the engine has to publish its state once more after it — on a CAT rig under
//! a lock nothing else may for a long while.
//!
//! One test function on purpose: `SDROXIDE_CONFIG_DIR` is process-global.

use std::time::{Duration, Instant};

use sdroxide_radio::{Complex32, EngineConfig, IqSource, Result, start_engine};
use sdroxide_types::{Command, DeviceCaps, RadioEvent, SatLockConfig, Vfo};

const DOWNLINK: f64 = 145_950_000.0;

struct Silent;
impl IqSource for Silent {
    fn sample_rate(&self) -> f64 {
        250_000.0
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

#[test]
fn a_refused_tune_is_restated_after_the_screens_hold() {
    let dir = std::env::temp_dir().join(format!("sdroxide-restate-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).expect("scratch dir");
    // SAFETY: this is the only test in this binary; nothing races the setter.
    unsafe { std::env::set_var("SDROXIDE_CONFIG_DIR", &dir) };
    let h = start_engine(Box::new(Silent), DeviceCaps::default(), EngineConfig::default());
    h.cmd_tx.send(Command::SetVfo { vfo: Vfo::A, hz: DOWNLINK }).unwrap();
    h.cmd_tx
        .send(Command::SetSatLock(Some(Box::new(SatLockConfig {
            norad_id: 7530,
            name: "OSCAR 7 (AO-7)".into(),
            tle: Some((
                "1 07530U 74089B   26205.50898980 -.00000033  00000+0  81693-4 0  9992".into(),
                "2 07530 101.9909 219.1448 0012602  61.1135  93.5622 12.53698681365193".into(),
            )),
            observer: Some((50.31, 18.71)),
            downlink_hz: DOWNLINK,
            uplink: None,
            doppler: false,
            ctcss_hz: None,
            rotator: false,
        }))))
        .unwrap();
    // Let the lock settle and drain what it published.
    std::thread::sleep(Duration::from_millis(600));
    while h.event_rx.try_recv().is_ok() {}

    // The drag: a tune the lock refuses.
    let sent = Instant::now();
    h.cmd_tx.send(Command::SetVfo { vfo: Vfo::A, hz: DOWNLINK - 13_500.0 }).unwrap();

    // Every state published says the lock's frequency, and one of them comes
    // after the screen's half-second hold has run out.
    let mut late = false;
    let mut late_count = 0;
    let deadline = sent + Duration::from_millis(2_000);
    while Instant::now() < deadline {
        while let Ok(ev) = h.event_rx.try_recv() {
            if let RadioEvent::State(s) = ev {
                assert_eq!(s.vfo_a_hz, DOWNLINK, "the refused tune moved the dial");
                if sent.elapsed() >= Duration::from_millis(600) {
                    late = true;
                    late_count += 1;
                }
            }
        }
        std::thread::sleep(Duration::from_millis(10));
    }
    eprintln!("states after the hold: {late_count}");
    assert!(late, "no state after the screen's dial hold ran out: the dragged dial would stay");

    drop(h.cmd_tx);
    let _ = std::fs::remove_dir_all(&dir);
}
