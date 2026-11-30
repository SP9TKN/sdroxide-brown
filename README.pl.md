# SDR Oxide — wersja SP9TKN

> 🇬🇧 English version: [README.md](README.md)

<!-- ecosystem-link:sdr -->
📻 Część **skanera SDR SP9TKN** — zobacz, [jak elementy działają razem](#część-skanera-sdr-sp9tkn).

> [!NOTE]
> **To fork programu [SDR Oxide Brown](https://github.com/madmedicnl/sdroxide-brown) autorstwa madmedicnl**, który sam
> powstał na bazie [SDR Oxide](https://github.com/dividebysandwich/sdroxide) autorstwa dividebysandwich — programu
> SDR (nadawczo-odbiorczego) w języku Rust. Oryginalne README jest w pliku
> **[README.sdroxide-brown.md](README.sdroxide-brown.md)**.
> Gałąź `sp9tkn` = Brown **v2.3.0.1+8** (commit `b12cc68e`, 7.11.2026) **+ commity SP9TKN**; program pokazuje wersję
> `2.3.0.1-sp9tkn.N`. Część o Dopplerze satelitarnym przez CAT została przyjęta do oryginału jako
> [PR #601](https://github.com/madmedicnl/sdroxide-brown/pull/601).

Wersja SP9TKN robi z SDR Oxide **stację-skaner na dwa pasma** dla Windows: dwa odbiorniki RTL-SDR (2 m i 70 cm)
skanujące naraz przemienniki i kanały simplex, wbudowany dekoder głosu cyfrowego, bezstratny bufor I/Q do cofania się
w czasie oraz zdalne sterowanie skanerem dla [panelu CYD](https://github.com/SP9TKN/cyd-monitor), strony www i pokrętła
Ulanzi. Interfejs jest po angielsku i **po polsku** (pełne tłumaczenie).

<p align="center">
  <img src="docs/images/web-scanner-desktop.png" width="70%" alt="Strona www skanera sterowana przez wersję SP9TKN: dwa radia z widmem, wodospadem i kafelkami kanałów">
  <img src="docs/images/scanner-transmission.png" width="26%" alt="Panel CYD: strona skanera w czasie transmisji">
</p>
<p align="center"><sub>Co umożliwiają łatki zdalnego sterowania: strona www skanera z
<a href="https://github.com/SP9TKN/cyd-monitor">CYD-Monitor</a> (oba radia, widmo z I/Q przez TCI, kafelki kanałów) i panel CYD,
który wyskakuje przy transmisji (obraz wygenerowany z kodu rysującego firmware panelu).</sub></p>

## Co dodaje wersja SP9TKN

| Obszar | Co robi |
|---|---|
| **Bufor I/Q (cofanie w czasie)** | bezstratny zapis surowego sygnału odbiornika na dysk (12–96 h, najlepiej dysk talerzowy) i odtwarzanie dowolnej chwili w osobnej karcie, z osią czasu i listą transmisji; transmisje oznaczane „z mową / bez mowy”, puste można ukryć; przy blokadzie SAT zapisuje częstotliwość z Dopplerem; odtwarzanie samo przechodzi do następnej transmisji (w oknie, na stronie www i przy zminimalizowanym oknie); wysokość listy ustawiana belką pod nią, osobno dla każdej karty |
| **Dekoder głosu cyfrowego** | wbudowany (DSDcc + mbelib): DMR, C4FM/YSF, D-STAR, NXDN, dPMR, z automatycznym przełączaniem analog/cyfra, śledzeniem przemiennika DMR i numerami rozmówców; skaner idzie dalej, gdy na kanale cyfrowym nie ma mowy |
| **Zdalne sterowanie skanerem** | polecenia rigctld dla skanera i bufora — start, stop, następny, przywołanie pamięci, pomijanie kanałów, blokada szumów, szerokość filtra (tabela niżej) |
| **Dźwięk po blokadzie szumów w TCI** | to, co przepuściła blokada, razem z głosem cyfrowym — strona www skanera gra to na telefonie |
| **Dźwięk** | wyrównywanie głośności korespondentów, korektor barwy dla trybów, wycinanie dudnienia i cichsze przerwy w AM lotniczym |
| **Poprawki RTL-SDR** | tuner R82xx nie gubi ustawień po błędzie USB; zapisy, których dongiel nie przyjął, są ponawiane — żadne przestrojenie nie przepada; dongiel, który ogłuchnie (szum daleko poniżej jego zwykłego poziomu i nic nie słychać) albo ciągle odrzuca polecenia, jest sam otwierany ponownie, a skanowanie trwa dalej |
| **Stabilność** | gniazda TCI i rigctld bez kręcącego się rdzenia na każdego klienta; kolejki stanu, mierników, spotów, SSTV i statusu satelity pod kontrolą przy zminimalizowanym oknie, a podgląd SSTV na żywo to jeden obraz dopisywany na miejscu (pamięć przestała rosnąć) |
| **Satelity przez CAT** | Doppler dla radiów CAT (IC-7100, FT-991A): blokada SAT trzyma częstotliwość, przełączanie łączy ISS, poprawny Doppler po ponownym połączeniu, widmo audio radia CAT nie przesuwa się z Dopplerem |
| **SSTV** | osobna galeria dla każdego radia, nazwy plików z datą i godziną UTC (`sstv-r4-2026-11-13_19-17-17_UTC.png`) |
| **Start „jak było”** | po starcie skaner i blokada SAT wracają do stanu sprzed zamknięcia; okienka narzędzi (SCAN, SATELLITE) są osobne dla każdej karty |
| **Interfejs** | pełne polskie tłumaczenie (Ustawienia → Język; po polsku startuje sam na polskim Windows), wybór panelu dla karty (prawy klik), chowanie karty radia z paska |

Bazą jest SDR Oxide Brown ze wszystkimi jego funkcjami — panadapter, pamięci, satelity, SSTV, FT8, dziennik i wiele
innych (zrzuty w [README.sdroxide-brown.md](README.sdroxide-brown.md)):

<p align="center">
  <img src="docs/images/01-main-window.jpg" width="49%" alt="Główne okno SDR Oxide Brown">
  <img src="docs/images/06-memories.png" width="49%" alt="Pamięci w SDR Oxide Brown">
</p>
<p align="center">
  <img src="docs/images/satellite.jpg" width="49%" alt="Satelity w SDR Oxide Brown">
  <img src="docs/images/sstv.jpg" width="49%" alt="SSTV w SDR Oxide Brown">
</p>
<p align="center"><sub>Zrzuty programu bazowego z dokumentacji SDR Oxide Brown.</sub></p>

## Zdalne sterowanie: rigctld i TCI

Każde radio ma własny wbudowany serwer Hamlib **rigctld** (SDR 2M na **4532**, SDR 70CM na **4533**) i serwer **TCI**
(**50001**, **50002**), wszystkie na 127.0.0.1 z wyłączonym nadawaniem. Wersja SP9TKN dodaje:

| Polecenie | Znaczenie |
|---|---|
| `g MEM 0` | uruchamia skaner radia na tym, co ma skanować (także `VFO`, `SLCT`, `PROG`) |
| `g STOP 0` | zatrzymuje skaner |
| `g NEXT 0` | opuszcza kanał, na którym skaner stoi, i skanuje dalej |
| `g EXCL <id>` / `g INCL <id>` | wyłącza pamięć ze skanowania / włącza z powrotem (trafia do `scanner.json` i okna SCAN) |
| `u SCAN` / `U SCAN 0\|1` | odczyt / ustawienie skanowania |
| `E <id>` | przywołanie kanału pamięci — częstotliwość, tryb, filtr, przesunięcie i ton razem |
| `l SQL` / `L SQL <v>` | odczyt / ustawienie blokady szumów bieżącego trybu |
| `M <tryb> <szerokość>` | tryb i szerokość filtra (FM do 48 kHz) |
| `u MUTE` / `U MUTE 0\|1` | wyciszenie samego radia |

TCI: klient, który wyśle `audio_heard:true;`, dostaje dźwięk **po** blokadzie szumów (z głosem cyfrowym) zamiast
dźwięku sprzed blokady przeznaczonego dla dekoderów; echo tej komendy mówi klientowi, że wersja to obsługuje. Gniazda
TCI i rigctld są blokujące dla każdego klienta, więc otwarte połączenie nie zajmuje już całego rdzenia.

## Paczka „Skaner SDR”

**[Releases](https://github.com/SP9TKN/sdroxide-brown/releases)** → `sdr-scanner-package_2026-11-14_win64.zip`
(276 MB, **po polsku**) — wszystko dla stacji-skanera w jednym folderze, bez instalacji:

| Folder / plik | Co to jest |
|---|---|
| `oxide\` | ta wersja SDR Oxide (`2.3.0.1-sp9tkn.25`), ustawienia startowe dla **dwóch odbiorników albo jednego**, **656 kanałów** (przemienniki SP6–SP9, simplex 2 m i 70 cm, PMR, CB) z listami „Skan 2m” i „Skan 70cm”, blokady szumów i korektor, głos Piper |
| `serwer\`, `firmware\` | [CYD-Monitor](https://github.com/SP9TKN/cyd-monitor): serwer (jeden plik exe) i firmware panelu dla płytek ILI9341 i ST7789 + esptool |
| `rtl-sdr\` | Zadig (sterownik WinUSB) i biblioteka rtl-sdr do nadania dwóm donglom różnych numerów seryjnych |
| `1-…cmd` … `5-…cmd` | kolejne kroki: sterownik → numery odbiorników → ustawienia Oxide i skróty na pulpicie → firmware panelu → serwer i autostart |
| `INSTRUKCJA.txt` | instrukcja krok po kroku; jest też w tym repozytorium: [docs/sdr-scanner-package-guide.pl.txt](docs/sdr-scanner-package-guide.pl.txt) |
| `zrodla\`, `licencje\` | źródła (łatka względem Brown v2.3.0.1+8 i CYD-Monitor) oraz teksty licencji |

**Trzeba mieć:** Windows 10/11 64-bit, jeden albo dwa odbiorniki RTL-SDR (sprawdzone na RTL-SDR Blog V4) z antenami na
2 m i 70 cm; opcjonalnie panel CYD (ESP32-2432S028R) i WiFi 2,4 GHz. Przy jednym odbiorniku jedno radio
„SDR 2M+70CM” skanuje obie listy na zmianę.

**W skrócie:** odblokuj i rozpakuj do `C:\Skaner-SDR` → `1-sterownik-odbiornikow-ZADIG.cmd` (WinUSB dla *Bulk-In,
Interface 0*) → przy dwóch odbiornikach `2-ustaw-numer-odbiornika.cmd` (po jednym donglu) →
`3-zainstaluj-ustawienia-oxide.cmd` → „SDR Oxide” z pulpitu → `4-wgraj-firmware-do-CYD.cmd` → `5-WLACZ-USLUGE.cmd`.
Strona www skanera jest wtedy pod `http://<IP komputera>:7793`.

## Budowanie

Windows, MSYS2 MINGW64, Rust z celem `x86_64-pc-windows-gnu`:

```bash
cargo build --release -p sdroxide --no-default-features --features "rtl433,sdroxide-radio/dsd-native"
```

Program wychodzi w `target/x86_64-pc-windows-gnu/release/sdroxide.exe`; obok trzeba położyć folder `assets/voices`.
`SDROXIDE_RELEASE=2.3.0.1-sp9tkn.N` ustawia wersję widoczną na pasku tytułu i w ustawieniach. Ogólne notatki
budowania oryginału: [BUILD-WINDOWS.md](BUILD-WINDOWS.md).

> [!WARNING]
> mbelib odtwarza mowę kodeków AMBE / IMBE, które w niektórych krajach mogą być objęte patentami. Dekoder jest do
> prywatnego nasłuchu.

<!-- ecosystem:sdr:start -->

## Część skanera SDR SP9TKN

SDR Oxide, WS-Monitor i pokrętło Ulanzi działają razem jako jeden skaner na dwa pasma: SDR Oxide słucha, panel 7" i strona www pokazują, co słychać, a pokrętło steruje nim jak gałka radia. Do 28 listopada 2026 robił to serwer CYD-Monitor ze swoim panelem 2,8"; nadal działają samodzielnie.

| Projekt | Rola |
|---|---|
| [SDR Oxide — wersja SP9TKN](https://github.com/SP9TKN/sdroxide-brown) **← tu jesteś** | odbiornik: dwa SDR-y (2 m i 70 cm) skanujące kanały pamięci; łatki dodają sterowanie skanerem przez rigctld, dźwięk po blokadzie szumów przez TCI i bufor I/Q |
| [WS-Monitor](https://github.com/SP9TKN/waveshare-monitor) — serwer | czyta SDR Oxide i obsługuje panel, stronę www skanera i pokrętło |
| [WS-Monitor](https://github.com/SP9TKN/waveshare-monitor) — panel | dotykowy ekran Waveshare ESP32-S3 7": ekran skanera z widmem, wodospadem, START / STOP / NEXT / MUTE i buforem I/Q; dymek z kanałem przy każdej transmisji, na każdym ekranie oprócz ustawień |
| [Wtyczka Ulanzi](https://github.com/SP9TKN/cyd-monitor/tree/main/ulanzi-plugin) | wtyczka Ulanzi Studio do pokrętła D100H: strojenie, wybór radia, skan, pamięci, szerokość filtra, zoom |
| [CYD-Monitor](https://github.com/SP9TKN/cyd-monitor) | wcześniejszy panel 2,8" ESP32 „Cheap Yellow Display” z serwerem, który robił to samo do 28 listopada 2026 |

![Strona www skanera: oba radia SDR Oxide z widmem, wodospadem i listą kanałów.](docs/images/web-scanner-desktop.png)
*Strona www skanera wystawiana przez serwer WS-Monitor (do 28 listopada 2026 przez CYD-Monitor): oba radia SDR Oxide z widmem, wodospadem i listą kanałów.*

```mermaid
flowchart LR
    S1["odbiornik SDR<br/>2 m"]
    S2["odbiornik SDR<br/>70 cm"]
    DIAL["pokrętło Ulanzi D100H"]
    WS["panel WS-Monitor<br/>7 cali, ekran skanera"]
    WEB["strona www<br/>telefon / komputer"]
    subgraph PC["komputer z Windows"]
        OX["SDR Oxide<br/>wersja SP9TKN"]
        SRV["serwer WS-Monitor"]
        ST["Ulanzi Studio<br/>+ wtyczka SDR Oxide"]
    end
    S1 --> OX
    S2 --> OX
    OX <-->|"rigctld: stan, polecenia"| SRV
    OX -->|"TCI: I/Q, dźwięk"| SRV
    SRV <-->|"WiFi"| WS
    SRV <-->|"HTTP"| WEB
    DIAL -->|"USB"| ST
    ST -->|"HTTP"| SRV
```

**Jak to działa**

1. **SDR Oxide** prowadzi dwa odbiorniki, *SDR 2M* i *SDR 70CM*; każdy skanuje swoje kanały pamięci. Każde radio ma
   wbudowany serwer Hamlib **rigctld** i serwer **TCI** na localhost. Łatki SP9TKN dodają to, czego potrzebuje zdalny
   skaner: start / stop / następny, przywołanie pamięci, pomijanie kanałów, blokadę szumów i szerokość filtra przez
   rigctld, dźwięk po blokadzie szumów przez TCI oraz bufor I/Q, który trzyma ostatnie transmisje do odsłuchu.
2. **Serwer WS-Monitor** kilka razy na sekundę pyta rigctld o częstotliwość i poziom. Częstotliwość, która stoi,
   z poziomem ponad blokadą szumów, to transmisja: **panel 7"** pokazuje dymek z radiem, nazwą kanału z pamięci
   SDR Oxide i częstotliwością, na każdym ekranie oprócz ustawień. Jego ekran skanera ma oba radia z widmem i wodospadem,
   START / STOP / NEXT / MUTE oraz bufor I/Q z kolorowym paskiem czasu transmisji.
3. Ten sam serwer wystawia **stronę www** dla telefonu albo komputera w sieci domowej: oba radia z widmem
   i wodospadem z I/Q przez TCI, lista kanałów, sterowanie skanerem i dźwięk skanera w przeglądarce, także w tle
   na Androidzie.
4. **Pokrętło Ulanzi D100H** każde zdarzenie przycisku i gałki wysyła przez wtyczkę jako zapytanie HTTP do serwera.
   Gdy SDR Oxide jest na wierzchu, gałka stroi wybrane radio, a przyciski wybierają radio, włączają i zatrzymują skan,
   przechodzą po pamięciach i zmieniają szerokość filtra; przy każdym innym oknie te same elementy są klawiszami
   multimediów i głośnością Windows.
5. Między transmisjami panel pokazuje pulpit komputera; u autora jest to [stacja APRS SP9TKN](https://github.com/SP9TKN/cyd-monitor/blob/main/README.pl.md#część-stacji-aprs-sp9tkn).

<!-- ecosystem:sdr:end -->

## Licencja

[GPL-3.0](LICENSE), taka sama jak oryginału. SDR Oxide © dividebysandwich, SDR Oxide Brown © madmedicnl
i współtwórcy; DSDcc (GPL-3.0) i mbelib (ISC) — ich autorzy; zmiany SP9TKN © 2026 SP9TKN.

**Narzędzia:** zmiany SP9TKN powstały z pomocą [Claude Code](https://claude.com/claude-code) (Anthropic) — asystent
AI do pisania kodu, testów i dokumentacji.
