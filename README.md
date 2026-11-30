# SDR Oxide — SP9TKN build

> 🇵🇱 Polish version: [README.pl.md](README.pl.md)

<!-- ecosystem-link:sdr -->
📻 Part of the **SP9TKN SDR scanner** — see [how the pieces work together](#part-of-the-sp9tkn-sdr-scanner).

> [!NOTE]
> **This is a fork of [SDR Oxide Brown](https://github.com/madmedicnl/sdroxide-brown) by madmedicnl**, itself based on
> [SDR Oxide](https://github.com/dividebysandwich/sdroxide) by dividebysandwich — a Rust SDR transceiver program.
> The original README is kept as **[README.sdroxide-brown.md](README.sdroxide-brown.md)**.
> Branch `sp9tkn` = Brown **v2.3.0.1+8** (commit `b12cc68e`, 7 Nov 2026) **+ the SP9TKN commits**; the program shows
> its version as `2.3.0.1-sp9tkn.N`. The satellite CAT Doppler/split part was accepted upstream as
> [PR #601](https://github.com/madmedicnl/sdroxide-brown/pull/601).

The SP9TKN build turns SDR Oxide into a **two-band scanner station** for Windows: two RTL-SDR receivers (2 m and
70 cm) scanning repeater and simplex channels at once, a built-in digital voice decoder, a lossless I/Q time-shift
buffer, and remote control of the scanner for a [CYD panel](https://github.com/SP9TKN/cyd-monitor), a web page and an
Ulanzi dial. The interface is available in English and **in Polish** (complete translation).

<p align="center">
  <img src="docs/images/web-scanner-desktop.png" width="70%" alt="The scanner web page driven by the SP9TKN build: two radios with spectrum, waterfall and channel tiles">
  <img src="docs/images/scanner-transmission.png" width="26%" alt="CYD panel: scanner page during a transmission">
</p>
<p align="center"><sub>What the remote-control patches make possible: the scanner web page of
<a href="https://github.com/SP9TKN/cyd-monitor">CYD-Monitor</a> (both radios, spectrum from TCI I/Q, channel tiles) and the CYD panel
popping up on a transmission (image generated from the panel firmware's drawing code).</sub></p>

## What the SP9TKN build adds

| Area | What it does |
|---|---|
| **I/Q buffer (time shift)** | lossless recording of a receiver's raw I/Q to disk (12–96 h, choose an HDD) and playback of any moment in a separate tab, with a timeline and a list of transmissions; transmissions marked with / without speech, empty ones can be hidden; under a satellite lock it records the Doppler-corrected frequency; playback goes on to the next transmission by itself (in the window, on the web page and with the window minimised); the list's height is set with a bar under it, per tab |
| **Digital voice decoder** | built in (DSDcc + mbelib): DMR, C4FM/YSF, D-STAR, NXDN, dPMR, with automatic analog/digital switching, DMR repeater tracking and talker IDs; the scanner moves on from a digital carrier with no speech in it |
| **Remote scanner control** | rigctld commands for the scanner and the buffer — start, stop, next, memory recall, skipping channels, squelch, filter width (table below) |
| **Audio after squelch over TCI** | what the squelch let through, digital voice included — the scanner web page plays it on a phone |
| **Audio** | voice level equalisation, an equaliser per mode, airband AM rumble removal and quieter gaps between words |
| **RTL-SDR fixes** | the R82xx tuner no longer loses its settings after a USB error; writes the dongle did not take are retried, so no retune is lost; a dongle that goes deaf (its noise far under its own usual level and nothing heard) or keeps refusing writes is reopened by itself and the scan carries on |
| **Stability** | TCI and rigctld sockets without a core spinning per client; state, meter, spot, SSTV and satellite status queues kept in check while the window is minimised, and the live SSTV picture is one texture written in place (memory stopped growing) |
| **Satellites over CAT** | Doppler for CAT rigs (IC-7100, FT-991A): the SAT lock holds the frequency, ISS link switching, correct Doppler after a reconnect, the CAT radio's audio spectrum does not drift with the Doppler |
| **SSTV** | a separate gallery per radio, file names with the UTC date and time (`sstv-r4-2026-11-13_19-17-17_UTC.png`) |
| **Restart as it was** | after a start the scanner and the SAT lock come back to their state before closing; tool windows (SCAN, SATELLITE) are per tab |
| **Interface** | complete Polish translation (Settings → Language; starts in Polish on Polish Windows), pane choice per tab (right click), hiding a radio's tab from the strip |

The base program is SDR Oxide Brown with all its features — panadapter, memories, satellites, SSTV, FT8, logbook and
more (screenshots in [README.sdroxide-brown.md](README.sdroxide-brown.md)):

<p align="center">
  <img src="docs/images/01-main-window.jpg" width="49%" alt="SDR Oxide Brown main window">
  <img src="docs/images/06-memories.png" width="49%" alt="SDR Oxide Brown memories">
</p>
<p align="center">
  <img src="docs/images/satellite.jpg" width="49%" alt="SDR Oxide Brown satellites">
  <img src="docs/images/sstv.jpg" width="49%" alt="SDR Oxide Brown SSTV">
</p>
<p align="center"><sub>Screenshots of the base program from the SDR Oxide Brown documentation.</sub></p>

## Remote control: rigctld and TCI

Each radio has its own built-in Hamlib **rigctld** server (SDR 2M on **4532**, SDR 70CM on **4533**) and **TCI**
server (**50001**, **50002**), all on 127.0.0.1 with transmit disabled. The SP9TKN build adds:

| Command | Meaning |
|---|---|
| `g MEM 0` | start the radio's scanner on what it is set to scan (also `VFO`, `SLCT`, `PROG`) |
| `g STOP 0` | stop the scanner |
| `g NEXT 0` | leave the channel the scan is holding on and carry on |
| `g EXCL <id>` / `g INCL <id>` | take a memory out of the memory scan / put it back (lands in `scanner.json` and the SCAN window) |
| `u SCAN` / `U SCAN 0\|1` | read / set scanning |
| `E <id>` | recall a memory channel — frequency, mode, filter, offset and tone together |
| `l SQL` / `L SQL <v>` | read / set the squelch of the current mode |
| `M <mode> <width>` | mode and filter width (FM up to 48 kHz) |
| `u MUTE` / `U MUTE 0\|1` | the radio's own mute |

TCI: a client that sends `audio_heard:true;` gets the audio **after** the squelch (with digital voice) instead of the
pre-squelch audio meant for decoders; the echo of the command tells the client the build supports it. The TCI and
rigctld sockets are blocking per client, so an open connection no longer takes a whole core.

## The SDR scanner package

**[Releases](https://github.com/SP9TKN/sdroxide-brown/releases)** → `sdr-scanner-package_2026-11-14_win64.zip`
(276 MB, **in Polish**) — everything for the scanner station in one folder, no installation:

| Folder / file | What it is |
|---|---|
| `oxide\` | this build of SDR Oxide (`2.3.0.1-sp9tkn.25`), starter settings for **two receivers or one**, **656 channels** (repeaters of SP6–SP9, 2 m and 70 cm simplex, PMR, CB) with the scan lists "Skan 2m" and "Skan 70cm", squelch and EQ, the Piper voice |
| `serwer\`, `firmware\` | [CYD-Monitor](https://github.com/SP9TKN/cyd-monitor): the server (single exe) and the panel firmware for ILI9341 and ST7789 boards + esptool |
| `rtl-sdr\` | Zadig (WinUSB driver) and the rtl-sdr library for giving two dongles different serial numbers |
| `1-…cmd` … `5-…cmd` | the steps: driver → serial numbers → Oxide settings and desktop shortcuts → panel firmware → server and autostart |
| `INSTRUKCJA.txt` | the step-by-step guide (Polish); also in this repository: [docs/sdr-scanner-package-guide.pl.txt](docs/sdr-scanner-package-guide.pl.txt) |
| `zrodla\`, `licencje\` | sources (the patch against Brown v2.3.0.1+8 and CYD-Monitor) and licence texts |

**Needs:** Windows 10/11 64-bit, one or two RTL-SDR receivers (tested with RTL-SDR Blog V4) with antennas for 2 m and
70 cm; optional: a CYD panel (ESP32-2432S028R) and 2.4 GHz Wi-Fi. With one receiver a single radio "SDR 2M+70CM" scans
both lists in turn.

**In short:** unblock and unpack to `C:\Skaner-SDR` → `1-sterownik-odbiornikow-ZADIG.cmd` (WinUSB for *Bulk-In,
Interface 0*) → with two receivers `2-ustaw-numer-odbiornika.cmd` (one dongle at a time) →
`3-zainstaluj-ustawienia-oxide.cmd` → start "SDR Oxide" from the desktop → `4-wgraj-firmware-do-CYD.cmd` →
`5-WLACZ-USLUGE.cmd`. The scanner web page is then at `http://<PC IP>:7793`.

## Building

Windows, MSYS2 MINGW64, Rust with the `x86_64-pc-windows-gnu` target:

```bash
cargo build --release -p sdroxide --no-default-features --features "rtl433,sdroxide-radio/dsd-native"
```

The program lands in `target/x86_64-pc-windows-gnu/release/sdroxide.exe`; put the `assets/voices` folder next to it.
`SDROXIDE_RELEASE=2.3.0.1-sp9tkn.N` sets the version shown in the title bar and in Settings. The general build notes of
the original are in [BUILD-WINDOWS.md](BUILD-WINDOWS.md).

> [!WARNING]
> mbelib reproduces the speech of the AMBE / IMBE codecs, which may be covered by patents in some countries. The
> decoder is meant for private listening.

<!-- ecosystem:sdr:start -->

## Part of the SP9TKN SDR scanner

SDR Oxide, WS-Monitor and an Ulanzi dial work together as one two-band scanner: SDR Oxide listens, the 7" panel and a web page show what it hears, and the dial controls it like the knob of a radio. Until 28 November 2026 the CYD-Monitor server and its 2.8" panel did this job; they still work on their own.

| Project | Role |
|---|---|
| [SDR Oxide — SP9TKN build](https://github.com/SP9TKN/sdroxide-brown) **← you are here** | the receiver: two SDRs (2 m and 70 cm) scanning memory channels; the patches add scanner control over rigctld, the audio after squelch over TCI and the I/Q buffer |
| [WS-Monitor](https://github.com/SP9TKN/waveshare-monitor) — server | reads SDR Oxide and drives the panel, the scanner web page and the dial |
| [WS-Monitor](https://github.com/SP9TKN/waveshare-monitor) — panel | Waveshare ESP32-S3 7" touch display: scanner screen with spectrum, waterfall, START / STOP / NEXT / MUTE and the I/Q buffer; a bubble with the channel on every transmission, on every screen but settings |
| [Ulanzi plugin](https://github.com/SP9TKN/cyd-monitor/tree/main/ulanzi-plugin) | Ulanzi Studio plugin for the D100H dial: tuning, radio select, scan, memories, filter width, zoom |
| [CYD-Monitor](https://github.com/SP9TKN/cyd-monitor) | the earlier 2.8" ESP32 "Cheap Yellow Display" panel and its server, which did the same until 28 November 2026 |

![The scanner's web page: both SDR Oxide radios with spectrum, waterfall and the channel list.](docs/images/web-scanner-desktop.png)
*The scanner's web page, served by the WS-Monitor server (before 28 November 2026 by CYD-Monitor): both SDR Oxide radios with spectrum, waterfall and the channel list.*

```mermaid
flowchart LR
    S1["SDR receiver<br/>2 m"]
    S2["SDR receiver<br/>70 cm"]
    DIAL["Ulanzi D100H dial"]
    WS["WS-Monitor panel<br/>7 in, scanner screen"]
    WEB["web page<br/>phone / PC"]
    subgraph PC["Windows PC"]
        OX["SDR Oxide<br/>SP9TKN build"]
        SRV["WS-Monitor server"]
        ST["Ulanzi Studio<br/>+ SDR Oxide plugin"]
    end
    S1 --> OX
    S2 --> OX
    OX <-->|"rigctld: state, commands"| SRV
    OX -->|"TCI: I/Q, audio"| SRV
    SRV <-->|"Wi-Fi"| WS
    SRV <-->|"HTTP"| WEB
    DIAL -->|"USB"| ST
    ST -->|"HTTP"| SRV
```

**How it works**

1. **SDR Oxide** runs two receivers, *SDR 2M* and *SDR 70CM*, each scanning its own memory channels. Each radio has a
   built-in Hamlib **rigctld** server and a **TCI** server on localhost. The SP9TKN patches add what a remote scanner
   needs: start / stop / next, memory recall, skipping channels, squelch and filter width over rigctld, the audio
   after squelch over TCI, and an I/Q buffer that keeps the last transmissions for replay.
2. The **WS-Monitor server** asks rigctld several times a second for the frequency and the level. A frequency that
   stays put with the level above squelch is a transmission: the **7" panel** shows a bubble with the radio, the
   channel name from SDR Oxide's memories and the frequency, on every screen but settings. Its scanner screen has both
   radios with spectrum and waterfall, START / STOP / NEXT / MUTE, and the I/Q buffer with a coloured timeline of the
   transmissions.
3. The same server serves a **web page** for a phone or a PC on the home network: both radios with spectrum and
   waterfall from the TCI I/Q stream, the channel list, scanner controls and the scanner audio in the browser, also
   in the background on Android.
4. The **Ulanzi D100H dial** sends every button and knob event through the plugin as an HTTP request to the server.
   With SDR Oxide in front, the knob tunes the selected radio and the buttons pick the radio, start and stop the
   scan, step through the memories and change the filter width; with any other window in front, the same controls
   are media keys and the Windows volume.
5. Between transmissions the panel mirrors the PC desktop; at the author's station that is the
   [SP9TKN APRS station](https://github.com/SP9TKN/cyd-monitor#part-of-the-sp9tkn-aprs-station).

<!-- ecosystem:sdr:end -->

## License

[GPL-3.0](LICENSE), the same as the original. SDR Oxide © dividebysandwich, SDR Oxide Brown © madmedicnl and
contributors; DSDcc (GPL-3.0) and mbelib (ISC) by their authors; the SP9TKN changes © 2026 SP9TKN.

**Tools:** the SP9TKN changes were developed with [Claude Code](https://claude.com/claude-code) (Anthropic) — AI
assistant used for coding, testing and documentation.
