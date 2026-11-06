//! The raw I/Q ring buffer ("time shift"): a receiver keeps the last 12 to 96
//! hours of its own signal on disk, and another radio tab plays any moment of
//! it back as though it were the air. See `sdroxide_types::timeshift` for the
//! settings, [`format`] for the files, [`recorder`] for the writing side and
//! [`player`] for the reading side.

pub mod cursor;
pub mod format;
pub mod player;
pub mod recorder;

pub use player::TimeShiftSource;
pub use recorder::{Msg, RecConfig, Recorder, Status};

use crate::Complex32;

/// Lower the calling thread below the engine and the UI, and put its disk I/O
/// in the background class: the buffer must never take time from receiving.
pub fn lower_thread_priority() {
    #[cfg(windows)]
    {
        #[link(name = "kernel32")]
        unsafe extern "system" {
            fn GetCurrentThread() -> isize;
            fn SetThreadPriority(thread: isize, priority: i32) -> i32;
        }
        const THREAD_MODE_BACKGROUND_BEGIN: i32 = 0x0001_0000;
        const THREAD_PRIORITY_BELOW_NORMAL: i32 = -1;
        // SAFETY: plain Win32 calls on the pseudo-handle of this thread.
        unsafe {
            SetThreadPriority(GetCurrentThread(), THREAD_MODE_BACKGROUND_BEGIN);
            SetThreadPriority(GetCurrentThread(), THREAD_PRIORITY_BELOW_NORMAL);
        }
    }
}

/// Tell the recorder how to read the free space (the config crate's probe).
pub fn set_free_space_probe(f: fn(&std::path::Path) -> Option<(u64, u64)>) {
    if let Ok(mut g) = recorder::FREE_SPACE.lock() {
        *g = Some(f);
    }
}

/// A block as the recorder wants it: the front end's own eight-bit pairs when
/// every sample is on that grid (an RTL-SDR's are), sixteen-bit pairs when not.
pub fn block_msg(wall_us: i64, iq: &[Complex32]) -> Msg {
    let mut bytes = Vec::with_capacity(iq.len() * 2);
    for z in iq {
        match (format::f32_to_u8_exact(z.re), format::f32_to_u8_exact(z.im)) {
            (Some(i), Some(q)) => {
                bytes.push(i);
                bytes.push(q);
            }
            _ => {
                let mut data = Vec::with_capacity(iq.len() * 2);
                for z in iq {
                    data.push(format::f32_to_i16(z.re));
                    data.push(format::f32_to_i16(z.im));
                }
                return Msg::I16 { wall_us, data };
            }
        }
    }
    Msg::U8 { wall_us, data: bytes }
}

pub fn now_us() -> i64 {
    recorder::now_us()
}
