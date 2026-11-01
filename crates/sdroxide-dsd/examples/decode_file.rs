//! Decode a raw recording of an FM discriminator (S16LE, 48 kHz, mono) and report what
//! was found, to judge the decoder without a radio:
//!
//!     decode_file <in.dis> [out.wav] [gain]

use sdroxide_dsd::{Presence, RATE_HZ, Receiver};

fn main() {
    let args: Vec<String> = std::env::args().collect();
    let bytes = std::fs::read(&args[1]).expect("read input");
    let gain: f32 = args.get(3).and_then(|g| g.parse().ok()).unwrap_or(1.0);
    let samples: Vec<i16> = bytes
        .chunks_exact(2)
        .map(|b| {
            let s = i16::from_le_bytes([b[0], b[1]]) as f32 * gain;
            s.clamp(-32767.0, 32767.0) as i16
        })
        .collect();

    let mut rx = Receiver::new();
    let (mut a, mut b) = (Vec::new(), Vec::new());
    let mut presence = Presence::default();
    let mut shown = String::new();
    let started = std::time::Instant::now();
    let (mut first_digital, mut digital_blocks, mut switches) = (None, 0usize, 0u32);
    let (mut was_digital, mut proofs, mut framed) = (false, 0u64, 0usize);
    for (i, chunk) in samples.chunks(480).enumerate() {
        let done = rx.push(chunk, &mut a, &mut b);
        proofs += done.proofs as u64;
        framed += done.in_frame;
        let digital = presence.update(chunk.len(), done.proofs);
        if digital {
            first_digital.get_or_insert(i);
            digital_blocks += 1;
        }
        switches += (digital != was_digital) as u32;
        was_digital = digital;
        let st = rx.status();
        let now = if digital {
            format!("{} {}", st.system.unwrap_or("?"), st.parties)
        } else {
            "analog".to_string()
        };
        if now != shown {
            println!("{:7.2} s  {now}", i as f32 / 100.0);
            shown = now;
        }
    }
    let secs = samples.len() as f32 / RATE_HZ as f32;
    let spent = started.elapsed().as_secs_f32();
    let (pa, pb) = (peak(&a), peak(&b));
    println!(
        "recording {secs:.1} s, decoded in {spent:.2} s ({:.1}% of a core for one receiver)",
        100.0 * spent / secs
    );
    println!(
        "digital from {:?} s, {:.0}% of the time, {switches} switches",
        first_digital.map(|i| i as f32 / 100.0),
        100.0 * digital_blocks as f32 / (samples.len() / 480) as f32
    );
    println!(
        "proof points {proofs}, in a frame {:.0}% of the time",
        100.0 * framed as f32 / samples.len() as f32
    );
    println!(
        "audio: slot A {:.1} s peak {pa}, slot B {:.1} s peak {pb}",
        a.len() as f32 / RATE_HZ as f32,
        b.len() as f32 / RATE_HZ as f32
    );
    if let Some(path) = args.get(2).filter(|p| p.as_str() != "-") {
        let mono = if a.len() >= b.len() { &a } else { &b };
        write_wav(path, mono);
    }
}

fn peak(s: &[i16]) -> i32 {
    s.iter().map(|v| (*v as i32).abs()).max().unwrap_or(0)
}

fn write_wav(path: &str, s: &[i16]) {
    let data_len = (s.len() * 2) as u32;
    let mut out = Vec::with_capacity(44 + s.len() * 2);
    out.extend_from_slice(b"RIFF");
    out.extend_from_slice(&(36 + data_len).to_le_bytes());
    out.extend_from_slice(b"WAVEfmt ");
    out.extend_from_slice(&16u32.to_le_bytes());
    out.extend_from_slice(&1u16.to_le_bytes());
    out.extend_from_slice(&1u16.to_le_bytes());
    out.extend_from_slice(&RATE_HZ.to_le_bytes());
    out.extend_from_slice(&(RATE_HZ * 2).to_le_bytes());
    out.extend_from_slice(&2u16.to_le_bytes());
    out.extend_from_slice(&16u16.to_le_bytes());
    out.extend_from_slice(b"data");
    out.extend_from_slice(&data_len.to_le_bytes());
    for v in s {
        out.extend_from_slice(&v.to_le_bytes());
    }
    std::fs::write(path, out).expect("write wav");
}
