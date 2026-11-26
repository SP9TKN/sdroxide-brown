//! The SSTV decoder's status stream does not pile up for a window that is not
//! reading.
//!
//! SP9TKN, 2026-11-26: the IC-7100, switched off and hidden, carried an ISS
//! lock on from 11.11 and with it the SSTV decoder, which reported its status
//! six or seven times a second straight into the event queue. With Oxide
//! minimised nobody read it: about 4000 every ten minutes, Oxide ~1 MB a minute
//! bigger (found by the per-radio queue report of sp9tkn.32). Past the backlog
//! the status is now dropped, as the meters are.

use std::time::Duration;

use sdroxide_radio::{Complex32, EngineConfig, IqSource, Result, start_engine};
use sdroxide_types::{Command, DeviceCaps, Mode, PlaybackCommand, RadioEvent, RxId, Vfo};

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

#[test]
fn a_minimised_window_does_not_collect_the_sstv_status() {
    let dir = std::env::temp_dir().join(format!("sdroxide-sstvbacklog-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).expect("scratch dir");
    // SAFETY: the only test in this binary; nothing races the setter.
    unsafe { std::env::set_var("SDROXIDE_CONFIG_DIR", &dir) };
    let caps = DeviceCaps { freq_ranges_rx: vec![(24e6, 1766e6)], ..Default::default() };
    let mut h = start_engine(Box::new(Silent), caps, EngineConfig::default());
    h.cmd_tx.send(Command::SetVfo { vfo: Vfo::A, hz: DOWNLINK }).unwrap();
    // What the IC-7100 was doing under its ISS lock: listening for SSTV.
    h.cmd_tx.send(Command::SetMode { rx: RxId::Main, mode: Mode::SstvFm }).unwrap();
    std::thread::sleep(Duration::from_millis(2000));

    // The window stops reading, and the queue is already long.
    for _ in 0..300 {
        h.cmd_tx.send(Command::Playback(PlaybackCommand::Pause(true))).unwrap();
    }
    std::thread::sleep(Duration::from_millis(2500));

    let mut events = Vec::new();
    while let Ok(ev) = h.event_rx.try_recv() {
        events.push(ev);
    }
    let last_notice = events
        .iter()
        .rposition(|e| matches!(e, RadioEvent::Notice(Some(n)) if n.contains("played back")))
        .expect("the notices were never sent");
    let before =
        events[..last_notice].iter().filter(|e| matches!(e, RadioEvent::SstvStatus(_))).count();
    let after =
        events[last_notice..].iter().filter(|e| matches!(e, RadioEvent::SstvStatus(_))).count();
    assert!(before > 0, "the SSTV decoder never reported, so nothing was tested");
    assert_eq!(
        after, 0,
        "{after} SSTV statuses were queued behind a backlog of {} events for a window that          was not reading",
        events.len()
    );

    let thread = h.thread.take();
    drop(h.cmd_tx);
    if let Some(t) = thread {
        let _ = t.join();
    }
    let _ = std::fs::remove_dir_all(&dir);
}
