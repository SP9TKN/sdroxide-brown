//! Digital voice reception: DMR, System Fusion, D-Star, NXDN and dPMR, recognised by
//! themselves from an FM discriminator's raw output.
//!
//! The decoding is DSDcc's, with mbelib for the vocoders. One decoder object runs at
//! one symbol rate, so a [`Receiver`] holds two: the 4800 baud family and the 2400
//! baud one. Whichever last proved its signal is the one listened to.

mod presence;
pub use presence::Presence;

/// The input rate the decoder takes, and the rate its audio comes back at.
pub const RATE_HZ: u32 = 48_000;

/// What the receiver makes of the signal right now.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Status {
    pub system: Option<&'static str>,
    pub voice: bool,
    pub parties: String,
}

/// What the decoder did with a stretch of input.
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct Activity {
    /// Samples of the input spent following a frame, real or not.
    pub in_frame: usize,
    /// Points earned towards [`Presence`] by checks that chance does not pass.
    pub proofs: u32,
}

#[cfg(feature = "native")]
mod native;
#[cfg(feature = "native")]
pub use native::Receiver;

/// Stands in when the decoder is left out of the build: takes everything, recognises
/// nothing.
#[cfg(not(feature = "native"))]
#[derive(Default)]
pub struct Receiver;

#[cfg(not(feature = "native"))]
impl Receiver {
    pub fn new() -> Self {
        Receiver
    }

    pub fn push(&mut self, _input: &[i16], _a: &mut Vec<i16>, _b: &mut Vec<i16>) -> Activity {
        Activity::default()
    }

    pub fn status(&self) -> Status {
        Status::default()
    }
}
