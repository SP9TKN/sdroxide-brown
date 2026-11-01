// A C face on DSDcc's decoder object, for the Rust side of this crate.

#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <string>

#include "dsd_decoder.h"

using DSDcc::DSDDecoder;

namespace {

// DSDcc pads its callsign fields with spaces.
std::string trimmed(const char *s) {
    std::string out(s ? s : "");
    size_t end = out.find_last_not_of(" \t\r\n");
    return end == std::string::npos ? std::string() : out.substr(0, end + 1);
}

// The source>target part of a DMR slot's status text, when it has been decoded.
std::string dmr_slot(const char *text) {
    if (!text || std::strlen(text) < 26 || text[16] != '>') {
        return std::string();
    }
    unsigned long src = std::strtoul(std::string(text + 8, 8).c_str(), nullptr, 10);
    unsigned long dst = std::strtoul(std::string(text + 18, 8).c_str(), nullptr, 10);
    if (src == 0 && dst == 0) {
        return std::string();
    }
    char out[64];
    std::snprintf(out, sizeof out, "%lu > %s%lu", src, text[17] == 'G' ? "TG " : "", dst);
    return out;
}

}  // namespace

extern "C" {

// `slow`: the 2400 baud family (dPMR, NXDN48) rather than the 4800 baud one. A
// decoder object runs at one symbol rate, so covering both takes two of them.
void *sdrx_dsd_new(int slow) {
    // DSDcc reports every frame it stumbles over here, whatever setQuiet says, and this
    // ends up in a log file for as long as the program runs.
    std::cerr.setstate(std::ios_base::badbit);
    DSDDecoder *d = new DSDDecoder();
    d->setQuiet();
    d->setDecodeMode(DSDDecoder::DSDDecodeNone, true);
    if (slow) {
        d->setDecodeMode(DSDDecoder::DSDDecodeNXDN48, true);
        d->setDecodeMode(DSDDecoder::DSDDecodeDPMR, true);
        d->setDataRate(DSDDecoder::DSDRate2400);
    } else {
        d->setDecodeMode(DSDDecoder::DSDDecodeDMR, true);
        d->setDecodeMode(DSDDecoder::DSDDecodeDStar, true);
        d->setDecodeMode(DSDDecoder::DSDDecodeYSF, true);
        d->setDecodeMode(DSDDecoder::DSDDecodeNXDN96, true);
        d->setDataRate(DSDDecoder::DSDRate4800);
    }
    d->setUpsampling(6);
    d->setStereo(false);
    // The vocoder's speech is bass-heavy without it; SDRangel offers the same switch.
    d->useHPMbelib(true);
    d->setTDMAStereo(false);
    return d;
}

void sdrx_dsd_free(void *h) {
    delete static_cast<DSDDecoder *>(h);
}

// Decode `n` samples of 48 kHz discriminator output. Audio comes back at 48 kHz, one
// buffer per voice channel (a TDMA system carries two). Returns how much was written.
// `in_frame` says for how many of the samples the decoder was following a frame.
void sdrx_dsd_push(void *h, const short *in, int n, short *out1, int *n1, short *out2, int *n2, int cap,
                   int *in_frame) {
    DSDDecoder *d = static_cast<DSDDecoder *>(h);
    int w1 = 0, w2 = 0, framed = 0;
    for (int i = 0; i < n; i++) {
        d->run(in[i]);
        framed += d->inFrame() ? 1 : 0;
        int got = 0;
        short *a = d->getAudio1(got);
        if (got > 0) {
            int take = got < cap - w1 ? got : cap - w1;
            if (take > 0) {
                std::memcpy(out1 + w1, a, take * sizeof(short));
                w1 += take;
            }
            d->resetAudio1();
        }
        got = 0;
        a = d->getAudio2(got);
        if (got > 0) {
            int take = got < cap - w2 ? got : cap - w2;
            if (take > 0) {
                std::memcpy(out2 + w2, a, take * sizeof(short));
                w2 += take;
            }
            d->resetAudio2();
        }
    }
    *n1 = w1;
    *n2 = w2;
    *in_frame = framed;
}

// Points the decoder has earned by checks chance does not pass, since it was made.
unsigned int sdrx_dsd_proofs(void *h) {
    return static_cast<DSDDecoder *>(h)->proofs();
}

// The kind of frame last proved, as `DSDDecoder::DSDSyncType`.
int sdrx_dsd_proved_sync(void *h) {
    return static_cast<int>(static_cast<DSDDecoder *>(h)->provedSync());
}

int sdrx_dsd_voice(void *h) {
    DSDDecoder *d = static_cast<DSDDecoder *>(h);
    return (d->getVoice1On() ? 1 : 0) | (d->getVoice2On() ? 2 : 0);
}

// Who is talking to whom, for the system last proved, in plain text.
void sdrx_dsd_parties(void *h, char *out, int len) {
    DSDDecoder *d = static_cast<DSDDecoder *>(h);
    std::string text;
    switch (d->provedSync()) {
    case DSDDecoder::DSDSyncDMRDataP:
    case DSDDecoder::DSDSyncDMRDataMS:
    case DSDDecoder::DSDSyncDMRVoiceP:
    case DSDDecoder::DSDSyncDMRVoiceMS: {
        std::string a = dmr_slot(d->getDMRDecoder().getSlot0Text());
        std::string b = dmr_slot(d->getDMRDecoder().getSlot1Text());
        if (d->getVoice1On() && !a.empty()) {
            text = a;
        } else if (d->getVoice2On() && !b.empty()) {
            text = b;
        } else {
            text = !a.empty() ? a : b;
        }
        break;
    }
    case DSDDecoder::DSDSyncYSF: {
        std::string src = trimmed(d->getYSFDecoder().getSrc());
        std::string dst = trimmed(d->getYSFDecoder().getDest());
        if (!src.empty()) {
            text = src + (dst.empty() ? "" : " > " + dst);
        }
        break;
    }
    case DSDDecoder::DSDSyncDStarP:
    case DSDDecoder::DSDSyncDStarN:
    case DSDDecoder::DSDSyncDStarHeaderP:
    case DSDDecoder::DSDSyncDStarHeaderN: {
        std::string src = trimmed(d->getDStarDecoder().getMySign().c_str());
        std::string dst = trimmed(d->getDStarDecoder().getYourSign().c_str());
        if (!src.empty()) {
            text = src + (dst.empty() ? "" : " > " + dst);
        }
        break;
    }
    case DSDDecoder::DSDSyncNXDNP:
    case DSDDecoder::DSDSyncNXDNN:
    case DSDDecoder::DSDSyncNXDNDataP:
    case DSDDecoder::DSDSyncNXDNDataN:
        if (d->getNXDNDecoder().getSourceId() || d->getNXDNDecoder().getDestinationId()) {
            char b[64];
            std::snprintf(b, sizeof b, "%u > %u", d->getNXDNDecoder().getSourceId(),
                          d->getNXDNDecoder().getDestinationId());
            text = b;
        }
        break;
    case DSDDecoder::DSDSyncDPMR:
    case DSDDecoder::DSDSyncDPMRPacket:
    case DSDDecoder::DSDSyncDPMRPayload:
    case DSDDecoder::DSDSyncDPMREnd:
        if (d->getDPMRDecoder().getOwnId() || d->getDPMRDecoder().getCalledId()) {
            char b[64];
            std::snprintf(b, sizeof b, "%u > %u", d->getDPMRDecoder().getOwnId(),
                          d->getDPMRDecoder().getCalledId());
            text = b;
        }
        break;
    default:
        break;
    }
    std::snprintf(out, len, "%s", text.c_str());
}

}  // extern "C"
