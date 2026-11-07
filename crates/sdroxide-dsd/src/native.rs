//! The real [`Receiver`], over the C shim around DSDcc.

use std::ffi::{CStr, c_char, c_int, c_uint, c_void};

use crate::{Activity, Status};

unsafe extern "C" {
    fn sdrx_dsd_new(slow: c_int) -> *mut c_void;
    fn sdrx_dsd_free(h: *mut c_void);
    fn sdrx_dsd_push(
        h: *mut c_void,
        input: *const i16,
        n: c_int,
        out1: *mut i16,
        n1: *mut c_int,
        out2: *mut i16,
        n2: *mut c_int,
        cap: c_int,
        in_frame: *mut c_int,
    );
    fn sdrx_dsd_proofs(h: *mut c_void) -> c_uint;
    fn sdrx_dsd_proved_sync(h: *mut c_void) -> c_int;
    fn sdrx_dsd_voice(h: *mut c_void) -> c_int;
    fn sdrx_dsd_parties(h: *mut c_void, out: *mut c_char, len: c_int);
}

/// The name of what a sync says the signal is, from `DSDDecoder::DSDSyncType`. `None` is
/// no sync at all, and also the syncs this crate does not ask for.
fn system_name(sync: c_int) -> Option<&'static str> {
    match sync {
        6 | 7 | 18 | 19 => Some("D-Star"),
        8 | 9 | 16 | 17 => Some("NXDN"),
        10..=13 => Some("DMR"),
        20..=23 => Some("dPMR"),
        24 => Some("C4FM"),
        _ => None,
    }
}

struct Decoder {
    h: *mut c_void,
    proofs: c_uint,
}

// The handle is owned here and DSDcc keeps no global state of its own.
unsafe impl Send for Decoder {}

impl Decoder {
    fn new(slow: bool) -> Self {
        Decoder { h: unsafe { sdrx_dsd_new(slow as c_int) }, proofs: 0 }
    }

    fn status(&self) -> Status {
        let system = system_name(unsafe { sdrx_dsd_proved_sync(self.h) });
        let voice = unsafe { sdrx_dsd_voice(self.h) } != 0;
        let mut text = [0 as c_char; 96];
        unsafe { sdrx_dsd_parties(self.h, text.as_mut_ptr(), text.len() as c_int) };
        let parties = unsafe { CStr::from_ptr(text.as_ptr()) }.to_string_lossy().into_owned();
        Status { system, voice, parties }
    }

    /// Points earned since the last call.
    fn new_proofs(&mut self) -> u32 {
        let now = unsafe { sdrx_dsd_proofs(self.h) };
        let new = now.wrapping_sub(self.proofs);
        self.proofs = now;
        new
    }
}

impl Drop for Decoder {
    fn drop(&mut self) {
        unsafe { sdrx_dsd_free(self.h) }
    }
}

/// Both decoders, fed the same samples.
///
/// The first of them to prove a signal owns it: only its speech is passed on, only its
/// proofs count and only it is asked what the signal is, until it has gone `OWNER_RELEASE`
/// without a proof. The other runs on all the while, so it can take over then. Without
/// that, a chance dPMR or NXDN proof of the slow one on a DMR repeater (about eight a day
/// on SM GLI) changed the label mid-call and mixed its "speech" into the call's.
pub struct Receiver {
    fast: Decoder,
    slow: Decoder,
    slow_proved_last: bool,
    /// `Some(true)` the slow decoder owns the signal, `Some(false)` the fast one.
    owner: Option<bool>,
    owner_quiet: usize,
    /// With no owner yet: each decoder's points, fast then slow, and samples since its last.
    score: [u32; 2],
    score_quiet: [usize; 2],
    buf: [Vec<i16>; 4],
}

/// Points that make a decoder the owner, as many as prove a signal digital to the switch.
const OWNER_POINTS: u32 = 3;

/// How long the owner of a signal may go without a proof before the other decoder may take
/// it: longer than any gap a running call has between checks.
const OWNER_RELEASE: usize = 2 * crate::RATE_HZ as usize;

/// Longest slice handed over in one go, which sizes the scratch buffers: mbelib makes
/// 160 samples of speech per 20 ms frame, 960 at this rate, and no frame takes less
/// than a frame's time to arrive.
const MAX_CHUNK: usize = 4800;
const AUDIO_CAP: usize = 4 * MAX_CHUNK;

impl Receiver {
    pub fn new() -> Self {
        Receiver {
            fast: Decoder::new(false),
            slow: Decoder::new(true),
            slow_proved_last: false,
            owner: None,
            owner_quiet: 0,
            score: [0; 2],
            score_quiet: [0; 2],
            buf: std::array::from_fn(|_| vec![0; AUDIO_CAP]),
        }
    }

    /// Decode discriminator samples at [`crate::RATE_HZ`]. Decoded speech is appended to
    /// `a` and `b`, one for each voice channel, at the same rate.
    ///
    /// Zero samples are the decoder's way of being told that the squelch is shut; a
    /// run of them ends whatever it was following.
    pub fn push(&mut self, input: &[i16], a: &mut Vec<i16>, b: &mut Vec<i16>) -> Activity {
        let mut activity = Activity::default();
        let owner = self.owner;
        for chunk in input.chunks(MAX_CHUNK) {
            let mut most_framed = 0;
            for (d, base, is_slow) in [(&self.fast, 0, false), (&self.slow, 2, true)] {
                let (mut n1, mut n2, mut framed) = (0, 0, 0);
                let (x, y) = self.buf.split_at_mut(base + 1);
                unsafe {
                    sdrx_dsd_push(
                        d.h,
                        chunk.as_ptr(),
                        chunk.len() as c_int,
                        x[base].as_mut_ptr(),
                        &mut n1,
                        y[0].as_mut_ptr(),
                        &mut n2,
                        AUDIO_CAP as c_int,
                        &mut framed,
                    );
                }
                most_framed = most_framed.max(framed as usize);
                if owner.is_none_or(|o| o == is_slow) {
                    a.extend_from_slice(&x[base][..n1 as usize]);
                    b.extend_from_slice(&y[0][..n2 as usize]);
                }
            }
            activity.in_frame += most_framed;
        }
        let (fast, slow) = (self.fast.new_proofs(), self.slow.new_proofs());
        if fast != slow && fast.max(slow) > 0 {
            self.slow_proved_last = slow > fast;
        }
        match self.owner {
            Some(o) => {
                let own = if o { slow } else { fast };
                self.owner_quiet = if own > 0 { 0 } else { self.owner_quiet + input.len() };
                activity.proofs = own;
                if self.owner_quiet >= OWNER_RELEASE {
                    self.owner = None;
                }
            }
            None => {
                // Owner only on a whole proof, the way the switch counts one: a single chance
                // point of the slow decoder at a carrier's start would otherwise have taken a
                // DMR signal away from the fast one for OWNER_RELEASE.
                for (i, got) in [fast, slow].into_iter().enumerate() {
                    if got > 0 {
                        self.score[i] = self.score[i].saturating_add(got);
                        self.score_quiet[i] = 0;
                    } else {
                        self.score_quiet[i] += input.len();
                        if self.score_quiet[i] >= crate::RATE_HZ as usize {
                            self.score[i] = 0;
                        }
                    }
                }
                let [f, s] = self.score;
                if f.max(s) >= OWNER_POINTS {
                    self.owner = Some(s > f);
                    self.owner_quiet = 0;
                    self.score = [0; 2];
                }
                activity.proofs = fast + slow;
            }
        }
        activity
    }

    /// What the decoder that owns the signal makes of it, or with no owner the one that
    /// last proved anything.
    pub fn status(&self) -> Status {
        let slow = self.owner.unwrap_or(self.slow_proved_last);
        if slow { self.slow.status() } else { self.fast.status() }
    }
}

impl Default for Receiver {
    fn default() -> Self {
        Self::new()
    }
}
