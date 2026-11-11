//! Moving a satellite lock between the links of one satellite (SP9TKN,
//! 2026-11-11: "switching between the ISS modes, the frequencies do not change
//! as they should").
//!
//! The lock holds the dial, so the tune that came with a link switch was
//! refused, and the new lock — the same satellite — kept the dial where it was.
//! Worse, the mode change that came with it took the dial to the mode's calling
//! frequency past the hold: SSTV-FM went to 144.500 and stayed there.
//!
//! One test function on purpose: `SDROXIDE_CONFIG_DIR` is process-global.

use std::time::{Duration, Instant};

use sdroxide_radio::{Complex32, EngineConfig, IqSource, Result, start_engine};
use sdroxide_types::{Command, DeviceCaps, Mode, RadioEvent, RadioState, RxId, SatLockConfig, Vfo};

const FIRST_LINK: f64 = 145_800_000.0;
const OTHER_LINK: f64 = 145_950_000.0;

/// AO-7, the set the other lock tests use: a real orbit, so the lock is real.
/// Doppler stays off here, so the dial is exactly where the lock put it.
fn lock(downlink_hz: f64) -> Command {
    Command::SetSatLock(Some(Box::new(SatLockConfig {
        norad_id: 7530,
        name: "OSCAR 7 (AO-7)".into(),
        tle: Some((
            "1 07530U 74089B   26205.50898980 -.00000033  00000+0  81693-4 0  9992".into(),
            "2 07530 101.9909 219.1448 0012602  61.1135  93.5622 12.53698681365193".into(),
        )),
        observer: Some((50.31, 18.71)),
        downlink_hz,
        uplink: None,
        doppler: false,
        ctcss_hz: None,
        rotator: false,
    })))
}

struct Silent;
impl IqSource for Silent {
    fn sample_rate(&self) -> f64 {
        250_000.0
    }
    fn center_hz(&self) -> f64 {
        FIRST_LINK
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

fn settle(
    h: &sdroxide_radio::EngineHandles,
    what: &str,
    ok: impl Fn(&RadioState) -> bool,
) -> RadioState {
    let deadline = Instant::now() + Duration::from_secs(8);
    let mut last = None;
    while Instant::now() < deadline {
        while let Ok(ev) = h.event_rx.try_recv() {
            if let RadioEvent::State(s) = ev {
                if ok(&s) {
                    return s;
                }
                last = Some(s.vfo_a_hz);
            }
        }
        std::thread::sleep(Duration::from_millis(10));
    }
    panic!("{what}: never settled (last dial {last:?})");
}

#[test]
fn a_lock_moved_to_another_link_takes_the_dial_there_and_a_mode_change_does_not() {
    let dir = std::env::temp_dir().join(format!("sdroxide-satlink-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).expect("scratch dir");
    // SAFETY: this is the only test in this binary; nothing races the setter.
    unsafe { std::env::set_var("SDROXIDE_CONFIG_DIR", &dir) };
    let h = start_engine(Box::new(Silent), DeviceCaps::default(), EngineConfig::default());
    h.cmd_tx.send(Command::SetVfo { vfo: Vfo::A, hz: FIRST_LINK }).unwrap();
    h.cmd_tx.send(Command::SetMode { rx: RxId::Main, mode: Mode::Nfm }).unwrap();
    h.cmd_tx.send(lock(FIRST_LINK)).unwrap();
    settle(&h, "the first link", |s| s.vfo_a_hz == FIRST_LINK && s.rx[0].mode == Mode::Nfm);

    // The switch: the lock moves to another link of the same satellite.
    h.cmd_tx.send(lock(OTHER_LINK)).unwrap();
    settle(&h, "the dial follows the lock to the other link", |s| s.vfo_a_hz == OTHER_LINK);

    // The link's mode under the lock: no calling-frequency jump (SSTV-FM's 2 m
    // dial is 144.500, nowhere near this link).
    h.cmd_tx.send(Command::SetMode { rx: RxId::Main, mode: Mode::SstvFm }).unwrap();
    let s = settle(&h, "SSTV-FM selected", |s| s.rx[0].mode == Mode::SstvFm);
    assert_eq!(s.vfo_a_hz, OTHER_LINK, "a mode change under the lock moved the dial");

    // The same lock arriving again (a DOPPLER or ROTATOR flip) moves nothing:
    // every state it publishes keeps the dial.
    h.cmd_tx.send(lock(OTHER_LINK)).unwrap();
    std::thread::sleep(Duration::from_millis(500));
    while let Ok(ev) = h.event_rx.try_recv() {
        if let RadioEvent::State(s) = ev {
            assert_eq!(s.vfo_a_hz, OTHER_LINK, "a resend of the same lock moved the dial");
        }
    }

    drop(h.cmd_tx);
    let _ = std::fs::remove_dir_all(&dir);
}
