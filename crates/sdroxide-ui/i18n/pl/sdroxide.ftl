# Polskie tłumaczenie interfejsu SDR Oxide (sp9tkn) — pełne: wszystkie teksty interfejsu.
# Etap 1: górny pasek, panel, widmo, skaner, satelity, SSTV, bufor I/Q, okna, główne ustawienia;
# etap 2: Ustawienia → Radio; etap 3: reszta (tryby cyfrowe, samoloty, Układ Słoneczny, dźwięk TX, serwery…).

language-name = Polski

layout-mode-auto = Auto

layout-mode-desktop = Komputer

layout-mode-tablet = Tablet

layout-mode-small = Mały ekran

layout-mode-phone = Telefon

chrome-style-angled = Ścięte

chrome-style-rectangular = Prostokątne

chrome-style-rounded = Zaokrąglone

chrome-style-gradient = Gradient

chrome-style-bevel = Wypukłe 3D

chrome-style-terminal = Terminal

settings-ui-display = Wyświetlanie

settings-ui-moved-note = Szczegółowość panadaptera, reakcję widma i szybkość przewijania wodospadu ustawia się przyciskiem SPEC na pasku wyświetlania — w wąskim oknie w menu DISP.

settings-ui-language = Język
    .hint = Język interfejsu. Instrukcja pod F1 i zapowiedzi głosowe są po angielsku, niezależnie od wyboru tutaj.

settings-ui-layout = Układ

settings-ui-theme = Motyw

settings-ui-button-style = Styl przycisków

settings-ui-frame-rate = Częstotliwość odświeżania ekranu

settings-ui-palette = Paleta wodospadu

settings-ui-tuning-buttons = Przyciski strojenia

settings-ui-tuning-buttons-show = Pokazuj na telefonie i tablecie
    .hint = Rząd przycisków krok w dół / krok / krok w górę pod paskiem sterowania na ekranie dotykowym. Nie ma tam kółka do przewijania cyfry ani gałki, więc bez nich jedynym sposobem na przesunięcie o znany krok jest wpisanie całej częstotliwości. Na komputerze nigdy nie są rysowane.

settings-ui-tuning-step = Krok: { $step }

settings-ui-tuning-snap = Pierwsze naciśnięcie dociąga do kroku
    .hint = Częstotliwość pozostawiona między dwiema wielokrotnościami kroku przechodzi na najbliższą w kierunku naciśnięcia — przy kroku 1 kHz 7 074 300 idzie w górę do 7 075 000, w dół do 7 074 000. Potem przyciski przesuwają o krok jak zwykle. Wyłączone: każde naciśnięcie przesuwa dokładnie o krok.

settings-ui-smoothing = Wygładzanie wodospadu

settings-ui-smoothing-interpolate = Interpolacja
    .hint = Miesza każdy piksel ekranu z sąsiednimi binami i wierszami, żeby sygnał wyglądał na ciągły tam, gdzie ekran jest szerszy niż transformata. Wyłącz, żeby mieć prostokątny wodospad — jeden blok na bin, jeden na wiersz — co jest potrzebne do odczytania kształtu sygnału z obrazu: interpolowanego sygnału nie da się odróżnić od naprawdę szerszego. Drugą połową tego jest większe FFT (przycisk FFT).

settings-ui-background = Tło widma

settings-ui-background-gradient = Gradient

settings-ui-background-top = góra

settings-ui-background-bottom = dół

settings-ui-spot-colours = Kolory etykiet spotów
    .hint = Kolor każdego źródła spotów: ramki u dołu wodospadu, plakietki na liście SPOTY i kropki na mapie świata.

settings-ui-spot-colour = Kolor spotów { $kind }

settings-ui-spot-colours-reset = Przywróć domyślne kolory wszystkich spotów

settings-ui-reset = Resetuj

settings-ui-bandplan-colours = Kolory planu pasm
    .hint = Odcień, jakim każda klasa przydziału jest malowana na pasku planu pasm u dołu wodospadu. Bloki są rysowane półprzezroczyście na wodospadzie, więc wychodzą tam ciemniej niż na próbce tutaj.

settings-ui-bandplan-colour = Kolor przydziałów { $kind }

settings-ui-bandplan-colours-reset = Przywróć domyślne kolory planu pasm

settings-ui-skimmer-font = Rozmiar czcionki skimmera

settings-ui-waterfall-font = Rozmiar czcionki wodospadu / widma

settings-ui-interface-font = Rozmiar czcionki interfejsu
    .hint = Skaluje cały interfejs — menu, okna dialogowe, okna, karty radiów, górny pasek i jego przyciski. Dwa rozmiary powyżej są względem niego.

settings-ui-cities = Miasta na mapach
    .hint =
        Rysuje miasta świata — kropka na miejsce, z nazwą obok, gdzie jest miejsce — na płaskich mapach: FT8/WSPR, APRS, ADS-B i AIS.

        To one głównie mówią, *gdzie* jest kropka na mapie całego świata, i to one są na niej najgęstsze. Wyłącz je, jeśli nazwy zasłaniają czytane stacje. Globus 3D się nie zmienia — jego miasta to światła po nocnej stronie, a nie znaczniki, i nic tam nie jest pisane na łączności.

settings-ui-cities-show = pokazuj miasta i ich nazwy

settings-ui-3d-view = Widok 3D

settings-ui-clouds = Rysowanie chmur

settings-ui-clouds-layered = Warstwowe

settings-ui-clouds-volumetric = Wolumetryczne

settings-ui-clouds-note = Jak warstwa CLOUDS w widoku 3D rysuje pogodę. Warstwowe układa przekroje przez troposferę i jest tańszą opcją. Wolumetryczne prowadzi przez nią promień, więc Słońce rzuca cień wierzchołków chmur na niższe warstwy, a błyskawice świecą z wnętrza burzy, a nie tylko rozjaśniają jej zewnętrze — kosztem kilkukrotnie większego obciążenia na piksel.

settings-rx-range = Zakres RX

settings-tx-range = Zakres TX

settings-audio-2 = Dźwięk z

settings-close-radio-configuration-kept = Zamknij to radio (jego konfiguracja zostaje zachowana)

settings-close-tab-close-radio-station = Zamknij tę kartę albo zamknij radio na jego stacji

settings-close-tab = Zamknij tę kartę

settings-rx-grid-reported = Odbiory przez to radio są zgłaszane z lokatora { $grid }, a nie z Twojego własnego.

settings-rx-grid-invalid = { $grid } nie jest lokatorem Maidenhead, więc nic, co odbiera to radio, nie jest zgłaszane. Cztery albo sześć znaków: dwie litery, dwie cyfry i opcjonalnie jeszcze dwie litery.

settings-tle-updated = Zaktualizowano { $n } { $n ->
        [one] subskrypcję
        [few] subskrypcje
        [many] subskrypcji
       *[other] subskrypcji
    }: { $total } satelitów.

settings-tle-updated-failed = Zaktualizowano { $ok } z { $n }; { $failed } nieudanych — zobacz wiersze powyżej.

settings-close-on-station = Zamknąć { $radio } na { $station }? Jego konfiguracja zostaje na tamtym komputerze; karta tutaj zamknie się razem z nim, tak samo u wszystkich innych.

settings-close-it-on = Zamknij na { $station }

settings-general-system-default = Domyślne systemu

settings-general-remote-access = Dostęp zdalny

settings-general-what-remote-client-browser-page = Co musi podać zdalny klient — strona w przeglądarce albo inne sdroxide uruchomione z --connect — zanim ta stacja pozwoli mu obsługiwać radio. Działa w trybie serwera (--server); zmiana obowiązuje od następnego logowania, bez restartu.

settings-general-username = Nazwa użytkownika

settings-general-password = Hasło

settings-general-clients-must-give-password-leaving = Klienci muszą podać hasło. Nazwę użytkownika można zostawić pustą.

settings-general-clients-must-sign = Klienci muszą się zalogować.

settings-general-empty-anyone-who-can-reach = ⚠ Puste: każdy, kto dotrze do portu serwera, może obsługiwać to radio na Twoim znaku. Ustaw hasło, zanim przekierujesz port.

settings-general-stored-clear-config-toml-like = Zapisane jawnym tekstem w config.toml, jak inne hasła, które przechowuje sdroxide.

settings-general-receive-audio-gain = Wzmocnienie dźwięku odbioru

settings-general-t-0-db = 0 dB

settings-general-extra-gain-everything-radio-sends =
    Dodatkowe wzmocnienie wszystkiego, co to radio wysyła do głośników, ponad regulację głośności. Zostaw 0 dB, chyba że radio jest ciche przy pełnej głośności: góra suwaka głośności to dźwięk taki, jaki przychodzi, więc może radio ściszyć, ale nigdy nie podgłośni, a wyjście dźwięku USB niektórych transceiverów jest wyraźnie poniżej pełnej skali.

    Zwiększaj po 6 dB. Za dużo przesteruje — dźwięk jest ograniczany na pełnej skali, a nie zawijany, więc przesada brzmi ostro, a nie głośno. Nagrania są robione przed tym wzmocnieniem i go nie dotyczy.

settings-general-reload-band-plan = WCZYTAJ PONOWNIE PLAN PASM

settings-general-re-read-bandplan-json-machine = Wczytuje ponownie bandplan.json na komputerze, do którego podłączone jest radio, i stosuje go — granice pasm, podzakresy i okna skimmera — bez restartu.

settings-general-running-station-s-own-band = Działa na własnym planie pasm stacji.

settings-general-running-built-iaru-tables = Działa na wbudowanych tabelach IARU.

settings-general-settings-file = Plik ustawień

settings-general-settings-are-machine-radio-attached = Ustawienia są na komputerze, do którego podłączone jest radio. Tam je wyeksportuj.

settings-general-export = EKSPORTUJ…

settings-general-write-every-setting-station-radios = Zapisuje wszystkie ustawienia tej stacji — radia, tryby, serwery, pamięci, plan pasm — do jednego pliku, który można przenieść na inną instalację. Dziennik łączności i zapisane hasła serwerów zostają tutaj.

settings-general-import = IMPORTUJ…

settings-general-replace-station-s-settings-ones = Zastępuje ustawienia tej stacji ustawieniami z pliku wyeksportowanego z innej instalacji. Potem uruchom sdroxide ponownie.

settings-general-import-overwrites-what-here-file = Import nadpisuje to, co jest tutaj, plik po pliku, i działa od następnego uruchomienia sdroxide — inaczej ustawienia już załadowane w pamięci zostałyby od razu zapisane z powrotem. Czego plik nie zawiera, zostaje bez zmian, więc paczka ze stacji z jednym radiem nie usunie tutaj drugiego radia. Dziennika łączności nigdy nie ma w pliku: jeśli chcesz go przenieść, wyeksportuj go jako ADIF z okna LOG.

settings-general-sdroxide-settings = ustawienia sdroxide

settings-general-swr-guard = Ochrona SWR

settings-general-stop-transmitting-high-swr = Przerwij nadawanie przy wysokim SWR

settings-general-trip = Próg zadziałania

settings-general-stops-transmission-when-radio-reports =
    Przerywa nadawanie, gdy radio zgłosi SWR równy lub wyższy od tej wartości, i blokuje nadawanie, dopóki tego nie potwierdzisz. Wyłapuje odłączoną antenę, uszkodzony kabel albo przełącznik zostawiony na złym porcie.

    Strojenie jest traktowane inaczej, bo karmienie niedopasowania jest jego celem: tuner antenowy dostaje podwójny próg i około pięciu sekund, zanim ochrona w ogóle zadziała. Ręczny tuner, który potrzebuje więcej czasu, wymaga wyłączenia ochrony na czas sesji.

    Wymaga radia, które podaje SWR przez CAT. Pomija pierwszą jedną piątą sekundy każdego nadawania i nie czeka na wysoką moc.

settings-general-per-mode-settings = Ustawienia dla trybów

settings-general-reset-every-mode = RESETUJ WSZYSTKIE TRYBY

settings-general-forget-every-mode-s-remembered = Zapomina zapamiętane dla każdego trybu AGC, blokadę szumów, redukcję szumów, notch i przełączniki stereo, i przywraca każdemu trybowi jego wartości domyślne.

settings-general-selecting-mode-lays-mode-s = Wybór trybu ustawia w odbiorniku jego własne wartości startowe AGC, blokady szumów, redukcji szumów, notcha i przełączników stereo, a zmiana którejś zapamiętuje ją tylko dla tego trybu. Przycisk z okrągłą strzałką na końcu rzędu filtrów i szumów odbiornika pokazuje, co zostało zmienione, i przywraca bieżący tryb.

settings-general-channels = Kanały

settings-general-band-plan-file = Każda granica pasma i podzakres pochodzą z { $path }, zapisanego za pierwszym razem z wbudowanych tabel IARU, a potem do Twojej edycji — zawęź pasmo do swojego pozwolenia, a sdroxide odmówi nadawania poza nim. Częstotliwości są w MHz; usuń plik, żeby dostać świeżą kopię domyślnych. To jest przydział regionalny, nie Twoje pozwolenie: Twoje warunki mogą być węższe, a plany krajowe różnią się w obrębie regionu.

settings-general-exported = Wyeksportowano { $note } — wybierz, gdzie zapisać.

settings-general-export-failed = Eksport nieudany: { $error }

settings-general-import-failed = Import nieudany: { $error }

settings-general-imported = { $summary } — uruchom sdroxide ponownie, żeby ich użyć.

settings-general-import-skipped = Pominięto { $path }: { $why }

settings-general-swr-tripped = ⚠ Obecnie zadziałało przy { $swr }:1 — nadawanie zablokowane.

settings-general-every-band-edge-sub-segment = Każda granica pasma i podzakres pochodzą z bandplan.json na komputerze, do którego podłączone jest radio. To jest przydział regionalny, nie Twoje pozwolenie: Twoje warunki mogą być węższe, a plany krajowe różnią się w obrębie regionu.

settings-tle-satellites-element-sets-frequencies = Satelity: zestawy elementów i częstotliwości

settings-tle-waiting-station-s-satellite-configuration = Czekam na konfigurację satelitów stacji…

settings-tle-tracker-already-fetches-celestrak-s = Tracker sam pobiera grupę amatorską z CelesTrak. To jest na wszystko inne: satelity pogodowe NOAA, cubesata zbyt nowego, żeby był w grupie, albo świeższy zestaw elementów niż ten, który przyszedł. Listy są pobierane — i przechowywane — tam, gdzie działa silnik radia, więc to ten sam zestaw satelitów, gdziekolwiek aplikacja jest otwarta.

settings-tle-subscriptions = Subskrypcje

settings-tle-listings-fetched-kept-current-same = Listy pobierane i aktualizowane co sześć godzin, tak jak zestaw amatorski. Odświeżane, gdy otwarte jest okno słoneczne, i przyciskiem AKTUALIZUJ TERAZ tutaj.

settings-tle-fetch-track-listing = Pobieraj i śledź tę listę

settings-tle-remove-subscription = Usuń tę subskrypcję

settings-tle-orbits = Orbity

settings-tle-which-satellites-listing-get-orbit = Które satelity z tej listy dostają pierścień orbity i etykietę. Cała grupa wymaga „wybranych”: dziewięćdziesiąt pierścieni naraz jest nieczytelne, a żadnego — zostawia dziewięćdziesiąt anonimowych kropek.

settings-tle-nothing-listing-sdroxide-s-curated = Nic z tej listy nie jest na liście wybranych sdroxide — ta lista to dziesięć satelitów amatorskich, więc zadziałałoby to dokładnie jak „żadne”.

settings-tle-all-satellites = wszystkie satelity

settings-tle-catalogue-numbers-keep-comma-separated = Numery katalogowe do zachowania, oddzielone przecinkami. Puste śledzi wszystko, co zawiera lista.

settings-tle-not-fetched-yet = jeszcze nie pobrano

settings-tle-subscription = + Subskrypcja

settings-tle-update-now = {" "}AKTUALIZUJ TERAZ{" "}

settings-tle-ask-radio-engine-fetch-every = Poproś silnik radia o pobranie teraz wszystkich włączonych subskrypcji

settings-tle-celestrak-groups = Grupy CelesTrak

settings-tle-pasted-element-sets = Wklejone zestawy elementów

settings-tle-one-off-these-do-not = Jednorazowo. Te się same nie aktualizują, a SGP4 przestaje liczyć zestaw elementów, gdy jest starszy o dwa tygodnie od swojej epoki — do wszystkiego, co chcesz zatrzymać, użyj subskrypcji.

settings-tle-track-one = Śledź ten

settings-tle-show-two-element-lines = Pokaż dwie linie elementów

settings-tle-remove = Usuń

settings-tle-paste-two-three-line-element = Wklej tutaj zestawy elementów dwu- lub trzyliniowe

settings-tle-add-pasted = + Dodaj wklejone

settings-tle-nothing-paste-box-looked-like = Nic w polu wklejania nie wyglądało na zestaw elementów.

settings-tle-clear-box = Wyczyść pole

settings-tle-frequencies = Częstotliwości

settings-tle-shown-under-pass-table-solar = Wyświetlane pod tabelą przelotów w oknie słonecznym. Wpis tutaj całkowicie zastępuje wbudowany dla tego numeru katalogowego, więc zacznij od jego kopii, chyba że chcesz pominąć resztę.

settings-tle-remove-satellite-s-entry = Usuń wpis tego satelity

settings-tle-link = ŁĄCZE

settings-tle-downlink = DOWNLINK

settings-tle-uplink = UPLINK

settings-tle-mode = TRYB

settings-tle-note = UWAGA

settings-tle-fm-repeater = Przemiennik FM

settings-tle-fm = FM

settings-tle-ctcss-67-0-hz = CTCSS 67.0 Hz

settings-tle-link-2 = + Łącze

settings-tle-copy-built = Kopiuj wbudowane

settings-tle-frequency-either-one-number-145 = Częstotliwość to jedna liczba (145.800) albo pasmo transpondera zapisane jako 145.950-145.970. Dla beaconu zostaw jeden kierunek pusty.

settings-tle-norad = NORAD

settings-tle-satellite = + Satelita

settings-tle-frequency-entry-needs-satellite-s = Wpis częstotliwości wymaga numeru katalogowego NORAD satelity.

settings-tle-subscription-age = { $count } satelitów · wiek { $age }

settings-tle-subscribed = Zasubskrybowano { $name }. Naciśnij AKTUALIZUJ TERAZ, żeby pobrać.

settings-tle-norad-too-stale = NORAD { $norad } · wiek { $age } — za stare do obliczeń

settings-tle-norad-age = NORAD { $norad } · wiek { $age }

settings-tle-norad-n = NORAD { $norad }

settings-tle-added = Dodano { $n } { $n ->
        [one] zestaw
        [few] zestawy
        [many] zestawów
       *[other] zestawu
    } elementów.

settings-tle-added-refreshed = Dodano { $added } i odświeżono { $r } { $r ->
        [one] zestaw
        [few] zestawy
        [many] zestawów
       *[other] zestawu
    } elementów.

settings-tle-links = { $n } { $n ->
        [one] łącze
        [few] łącza
        [many] łączy
       *[other] łącza
    }

settings-tle-replace-links = Zastąp te łącza wbudowanymi dla { $name }

topbar-volume-gain-agc-squelch-noise = Głośność, wzmocnienie, AGC, blokada szumów, redukcja szumów i odczyt RDS na radiofonii FM

topbar-receiver = ODBIORNIK

topbar-vfo-b-split-rit-xit = VFO A/B, split i przesunięcia RIT/XIT

topbar-tuning = STROJENIE

topbar-diversity-filter-which-way-combines = Filtr diversity: jak łączy dwie anteny, jak szybko się dostosowuje i zatrzymanie go w bieżącym położeniu

topbar-diversity = DIVERSITY

topbar-second-receiver-s-frequency-mode = Częstotliwość, tryb, filtr i poziom drugiego odbiornika

topbar-sub-receiver = DRUGI ODBIORNIK

topbar-transceiver-s-own-aerial-socket = Gniazdo antenowe transceivera i jego włącznik zasilania

topbar-radio = RADIO

topbar-tune-voice-keyer-drive-mic = Tune, nadawanie z nagrań głosowych oraz poziomy wysterowania i mikrofonu

topbar-transmit = NADAWANIE

topbar-tune = {" "}TUNE{" "}

topbar-display = WYŚWIETLANIE

topbar-logbook-spots-awards-memories-scanner = Dziennik łączności, spoty, dyplomy, pamięci, skaner, ustawienia i instrukcja

topbar-system = SYSTEM

topbar-linked = Połączone

topbar-not-linked = Niepołączone

topbar-bar-trace = pasek / linia

topbar-needle-bar-trace = wskazówka / pasek / linia

topbar-swap-vfos = Zamień VFO

topbar-copy-b = Kopiuj A do B

topbar-second-receiver-right-ear-tunes = Drugi odbiornik, w prawym uchu. Stroi się niezależnie od A/B — jego regulacje są w module SUB, a jego pasmo przepustowe na wodospadzie.

topbar-band-plan = , z planu pasm

topbar-repeater-shift-following-band-plan = Przesunięcie przemiennika: według planu pasm, który nie ma przesunięcia dla tej częstotliwości — simpleks

topbar-repeater-shift-transmit-above-below = Przesunięcie przemiennika: nadawanie powyżej lub poniżej częstotliwości strojenia, do pracy przez przemiennik. Teraz simpleks

topbar-repeater-shift = PRZESUNIĘCIE PRZEMIENNIKA

topbar-auto = AUTO

topbar-take-shift-band-plan-dial = Bierze przesunięcie z planu pasm, gdy zmienia się częstotliwość. Działa tylko w podzakresie wyjść przemienników — wszędzie indziej zostawia radio na simpleksie, więc kanały wywoławcze zostają simpleksowe.

topbar-offset = Przesunięcie

topbar-repeater-tone-ctcss-dcs-goes = Ton przemiennika: CTCSS/DCS nadawany pod głosem, impuls 1750 Hz i blokada tonowa odbioru

topbar-transmit-tone = TON NADAWANIA

topbar-set-here-sent-nfm-sub = ustawiany tutaj, nadawany w NFM — sygnalizacja podakustyczna należy do kanału FM

topbar-normal = NORMALNY

topbar-invert = ODWRÓCONY

topbar-bit-order-dcs-encoded-here = kolejność bitów, w jakiej DCS jest tu kodowany, przepisano ze standardu i nigdy nie sprawdzono na przemienniku — jeśli się nie otwiera, spróbuj CTCSS

topbar-t-1750-hz-burst = IMPULS 1750 HZ

topbar-every-over = PRZY KAŻDYM NADAWANIU

topbar-open-burst-every-time-transmitter = Otwieraj impulsem za każdym razem, gdy nadajnik się włącza

topbar-send = WYŚLIJ

topbar-send-burst-now-keying-transmitter = Wyślij impuls teraz — włączając nadajnik na jego czas, jeśli jeszcze nie nadaje

topbar-nfm-only-burst-fm-repeater = Tylko NFM: impuls otwiera przemiennik FM

topbar-receive-tone-squelch = BLOKADA TONOWA ODBIORU

topbar-require-receive-what-station-transmits = Wymagaj przy odbiorze tego, co ta stacja nadaje

topbar-hide-docked-band-selector-click = Ukryj zadokowany wybór pasma — kliknij ponownie, żeby go przywrócić

topbar-show-docked-band-selector = Pokaż zadokowany wybór pasma

topbar-band-mode = PASMO I TRYB

topbar-hide-band-chip-brings-back = Ukryj — przycisk pasma go przywróci

topbar-dec-off = DEC wył.

topbar-vol = Głośn.

topbar-counted-steps-not-decibels-what =


    Liczone w krokach, nie w decybelach: ile wart jest jeden krok, zależy od odbiornika, a w SDRplay także od pasma. W prawo to nadal więcej wzmocnienia.

topbar-gain = Wzmocn.

topbar-plutosdr-s-own-agc-setting =


    To wzmocnienie ustawia własne AGC PlutoSDR, więc przesuwanie suwaka nic nie daje. Ustaw Ustawienia → Radio → AGC na Ręczne, żeby sterować nim tutaj.

topbar-agc-hang-time-click-cycle = Czas podtrzymania AGC — kliknij, żeby przełączać: Off / Slow / Med / Fast

topbar-man = Ręcz.

topbar-manual-audio-gain-used-while = Ręczne wzmocnienie dźwięku, używane, gdy AGC jest wyłączone. Startuje od poziomu, który trzymało AGC w chwili wyłączenia.

topbar-radio-s-own-squelch-sent = Własna blokada szumów radia, wysyłana przez łącze sterujące. To przez nią naprawdę przechodzi dźwięk — programowa mogłaby tylko dodatkowo przymknąć to, co radio już przepuściło.

topbar-max-gain = maks. wzmocnienie

topbar-manual-gain = wzmocnienie ręczne

topbar-noise-reduction = redukcja szumów

topbar-impulse-noise-blanker = Wygaszacz zakłóceń impulsowych

topbar-auto-notch-cancel-constant-tone = Auto-notch: wycina stałe tony (interferencje)

topbar-binaural-audio-not-while-sub = Dźwięk binauralny — nie wtedy, gdy drugi odbiornik ma prawe ucho

topbar-binaural-audio-passband-spread-across = Dźwięk binauralny: pasmo przepustowe jest rozłożone na oba uszy, więc sygnały o różnych tonach dochodzą z różnych kierunków, a strojony przesuwa się w poprzek. Kliknij, żeby wrócić do mono

topbar-binaural-cw-spread-passband-across = Binauralne CW: rozkłada pasmo przepustowe na oba uszy, żeby sygnały o różnych tonach dochodziły z różnych kierunków — pile-up staje się kilkoma miejscami zamiast jednej zatłoczonej nuty, a strojona stacja przesuwa się w poprzek. Najlepiej na słuchawkach

topbar-binaural-audio-spread-passband-across = Dźwięk binauralny: rozkłada pasmo przepustowe na oba uszy. Przy fonii szum rozkłada się na cały obraz, a stacja zostaje w środku, czego łatwiej słuchać przez godzinę — kosztem tego, że sam głos też jest rozłożony. Najlepiej na słuchawkach

topbar-mute = WYCISZ

topbar-record-audio-raw-i-q = Nagrywaj dźwięk, surowe I/Q albo oba

topbar-wfm-stereo-forced-off-click = Stereo WFM wymuszenie wyłączone — kliknij dla stereo automatycznego

topbar-wfm-stereo-pilot-locked-click = Stereo WFM: pilot złapany. Kliknij, żeby wymusić mono

topbar-wfm-stereo-automatic-no-pilot = Stereo WFM: automatyczne, ta stacja nie nadaje pilota

topbar-rds-data-arriving-click-see = Przychodzą dane RDS — kliknij, żeby je zobaczyć

topbar-rds-no-data-station-click = RDS — brak danych z tej stacji. Kliknij mimo to, żeby zobaczyć diagnostykę dekodera

topbar-drm-decoding-click-details = DRM dekoduje — kliknij, żeby zobaczyć szczegóły

topbar-drm-click-decoder-s-state = DRM — kliknij, żeby zobaczyć stan dekodera

topbar-hd-radio-decoding-click-details = HD Radio dekoduje — kliknij, żeby zobaczyć szczegóły

topbar-hd-radio-click-decoder-s = HD Radio — kliknij, żeby zobaczyć stan dekodera

topbar-presets = PRESETY

topbar-width-per-sideband = SZEROKOŚĆ NA WSTĘGĘ

topbar-width = SZEROKOŚĆ

topbar-passband-width-hertz-type-drag = Szerokość pasma przepustowego w hercach — wpisz albo przeciągnij. Kliknij w pole, żeby wpisać dokładną wartość.

topbar-edges = GRANICE

topbar-low-edge-hz-carrier = Dolna granica, w Hz od nośnej

topbar-high-edge-hz-carrier = Górna granica, w Hz od nośnej

topbar-noise-reduction-voice-off-click = Redukcja szumów (fonia), wyłączona — kliknij, żeby wybrać silnik

topbar-mp3 = ● MP3

topbar-what-you-hear-mp3-receiver = To, co słyszysz, jako MP3: odbiornik w jednym kanale, a Twoje nadawanie w drugim. To jest nagranie łączności.

topbar-mono = MONO

topbar-mixed-one-channel-click-two = Zmiksowane do jednego kanału — kliknij, żeby mieć dwa

topbar-two-channels-rx-left-tx = Dwa kanały: RX z lewej, TX z prawej — kliknij, żeby mieć jeden zmiksowany

topbar-quick-clip = SZYBKI KLIP

topbar-stop-after = ZATRZYMAJ PO

topbar-no-stop = bez zatrzymania

topbar-auto-record = AUTO-NAGRYWANIE

topbar-set-squelch-auto-record-needs = Ustaw blokadę szumów — auto-nagrywanie potrzebuje jej, żeby rozpoznać ciszę

topbar-auto-record-needs-sdr-front = Auto-nagrywanie wymaga odbiornika SDR z programową blokadą szumów

topbar-stop-following-squelch = Przestań podążać za blokadą szumów

topbar-waiting-signal = czekam na sygnał

topbar-record-spectrum = NAGRYWAJ WIDMO

topbar-i-q-wav = ● I/Q WAV

topbar-i-q-wav-2 = I/Q WAV

topbar-raw-spectrum-receiver-delivering-stereo = Surowe widmo dostarczane przez odbiornik, jako stereofoniczny WAV 32-bit float (RF64 powyżej 4 GB), który otwierają SDR#, SDRuno, HDSDR i SDRangel — i który sdroxide sam odtwarza z --file. Duży: 8 bajtów na próbkę.

topbar-radio-hands-over-demodulated-audio = To radio przekazuje zdemodulowany dźwięk, więc nie ma I/Q do nagrania.

topbar-what-capture-costs-sample-rate = Ile kosztuje nagranie przy tej częstotliwości próbkowania

topbar-engine = SILNIK

topbar-no-noise-reduction-decoders-never = Bez redukcji szumów — dekodery i tak jej nie widziały

topbar-strength = SIŁA

topbar-tone = TON

topbar-ctcss-dcs-no-sub-audible = CTCSS / DCS — ten sygnał nie ma tonu podakustycznego

topbar-tone-squelch = BLOKADA TONOWA

topbar-carrier-squelch-open-any-signal = Blokada nośnej: otwiera się na każdym sygnale

topbar-require-tone-currently-being-received = Wymagaj tonu, który jest teraz odbierany

topbar-ctcss = CTCSS

topbar-any-dcs = DOWOLNY DCS

topbar-open-any-dcs-coded-signal = Otwiera się na każdym sygnale z kodem DCS. Którego ze 104 kodów używa, nie da się tu wiarygodnie odczytać, więc nie ma czego dokładniej wybierać

topbar-which-socket-back-radio-receiving =
    Na którym gnieździe z tyłu radio odbiera — jego własne polecenie ANT, to samo ustawienie co przycisk ANT na panelu. Kliknij, żeby przejść na następne.

    Wybór jest pamiętany dla każdego pasma i przywracany, gdy częstotliwość znów wejdzie w to pasmo.

topbar-radio-s-separate-receiving-antenna =
    Osobna antena odbiorcza radia, włączana do toru odbioru lub z niego wyłączana — jego własne ustawienie RX ANT. Antena na głównym gnieździe i tak zostaje do nadawania.

    Radio samo pamięta to dla każdego pasma, więc sdroxide odczytuje to po każdej zmianie pasma, zamiast przywracać ostatnio widziane: tylko kliknięcie tutaj to zmienia.

topbar-radio-s-own-power-switch =
    Własny włącznik zasilania radia, przez łącze sterujące, i jedyne prawdziwe wł./wył. w programie — a nie przełącznik LINK w sdroxide, który zamyka połączenie po stronie sdroxide, a radio dalej działa.

    Żeby ON w ogóle dotarło, część sterująca radia musi pozostać aktywna, gdy jest ono wyłączone: Network Control przez LAN albo port CI-V nadal zasilany z sieci przy radiu wyłączonym z przodu.

topbar-switch-radio = Włącz radio

topbar-switch-radio-off-audio-meters = Wyłącz radio. Dźwięk i mierniki zatrzymają się razem z nim.

topbar-what-second-aerial-click-swap =
    Do czego służy druga antena — kliknij, żeby zamienić.

    CANCEL odejmuje ją od pierwszej, ze wzmocnieniem, fazą i opóźnieniem, przy których lokalne źródło zakłóceń pokrywa się na obu: cyfrowa wersja fazera tłumiącego zakłócenia. COMBINE dodaje obie w fazie, która się wzmacnia, ważone tym, jak dobrze każda słyszy — odbiór diversity, który wypełnia zaniki.

topbar-hold = ZATRZYMAJ

topbar-stop-filter-moving-reach-moment = Zatrzymaj zmiany filtra. Użyj tego, gdy tylko pojawi się minimum: filtr, który dalej się dostosowuje, wyceluje w to, co stanie się najgłośniejsze, a na cichym paśmie to stacja, której słuchasz.

topbar-restart = RESTART

topbar-zero-filter-find-null-again = Wyzeruj filtr i znajdź minimum od nowa.

topbar-adapt = Adaptacja

topbar-how-fast-filter-chases-slow = Jak szybko filtr goni: z lewej powoli i stabilnie, z prawej zbiega w ułamku sekundy i widocznie szuka. Zacznij szybko, żeby znaleźć minimum, potem ZATRZYMAJ.

topbar-where-sub-receiver-listens-shift = Gdzie słucha drugi odbiornik. Kliknij wodospad z Shiftem albo przeciągnij wewnątrz jego pasma przepustowego, żeby go przesunąć.

topbar-dial = ←VFO

topbar-move-sub-receiver-main-dial = Przenieś drugi odbiornik na częstotliwość głównego

topbar-dial-2 = VFO←

topbar-move-main-dial-sub-receiver = Przenieś główną częstotliwość na drugi odbiornik

topbar-filter = Filtr

topbar-sub-receiver-passband-edges-hz = Granice pasma przepustowego drugiego odbiornika, w Hz

topbar-sub-receiver-level-plays-right = Poziom drugiego odbiornika (gra w prawym uchu)

topbar-ptt = {" "}PTT{" "}

topbar-voice-keyer-record-transmit-stored = Nagrania głosowe: nagrywanie i nadawanie zapisanych komunikatów

topbar-drive = Wysterowanie

topbar-tune-2 = Tune

topbar-mic = Mikr.

topbar-cessb = CESSB

topbar-microphone-gain = Wzmocnienie mikrofonu

topbar-deviation-how-far-mode-s =
    Dewiacja: jak bardzo pakiet tego trybu odchyla radio, które samo go moduluje. Nadajnik FM zamienia poziom dźwięku na odchylenie częstotliwości i nie ma ALC, które by to wyłapało, więc pełna skala na wejściu danych ustawionym pod fonię daje za dużą dewiację — co dla słuchacza brzmi zupełnie normalnie, a nikomu się nie dekoduje.

    Pamiętane dla każdego trybu, więc dewiacja ustawiona dla packetu 1200 bodów nigdy nie trafi do FT8.

topbar-transmit-audio-how-hard-mode =
    Dźwięk nadawania: jak mocno ten tryb wysterowuje modulator radia, które moduluje to, co mu wysyłamy — radio CAT na karcie dźwiękowej, FLEX, Icom na porcie sieciowym. Zmniejszaj, aż ALC radia ledwo się rusza, a moc ustaw w radiu; ALC pracujące na trybie cyfrowym o stałej obwiedni to przyczyna rozprysków.

    Wysterowanie to nie ta regulacja: w tych radiach Wysterowanie trafia do rejestru mocy radia i nigdy nie dotyka jego dźwięku.

    Pamiętane dla każdego trybu — FT8, RTTY, PSK i MCW mają każdy swoje.

topbar-tx-audio = Dźwięk TX

topbar-cw-psk-rtty-skimmers-decode = Skimmery CW / PSK / RTTY — dekodują sygnały w całym paśmie i zaznaczają je na wodospadzie

topbar-skimmers = SKIMMERY

topbar-run-skimmer = Uruchom ten skimmer

topbar-minimum-snr-decoded-signal-needs = Minimalny SNR, jaki musi mieć zdekodowany sygnał, żeby został zgłoszony

topbar-needs-wideband-iq-source = wymaga szerokopasmowego źródła IQ

topbar-cw-decoder = DEKODER CW

topbar-how-many-signals-model-reads = Ile sygnałów model czyta naraz. Pozostałe mają znacznik, ale bez tekstu.

topbar-spots = SPOTY

topbar-save-skimmer-s-spot-list = Zapisz listę spotów skimmera do pliku

topbar-show-hide-full-band-waterfall = Pokaż/ukryj pasek wodospadu całego pasma nad panadapterem — wszystko, co ten odbiornik widzi naraz

topbar-spectrum-waterfall-either-layer-both = Widmo i wodospad — jedna warstwa, obie albo żadna. Podświetlone, gdy widać obie.

topbar-spectrum = WIDMO

topbar-show-spectrum = POKAŻ WIDMO

topbar-draw-spectrum-line-across-top = Rysuj linię widma u góry panadaptera. Po wyłączeniu wodospad zajmuje całą wysokość.

topbar-peak-hold = PODTRZYMANIE SZCZYTÓW

topbar-trace-highest-level-each-column = Rysuj najwyższy poziom, jaki osiągnęła każda kolumna, nad bieżącą linią, z powolnym opadaniem — co działo się na paśmie, gdy patrzyłeś gdzie indziej

topbar-draw-spectrum-receding-surface-instead = Rysuj widmo jako oddalającą się powierzchnię zamiast płaskiej linii: najnowsze widmo z przodu, poprzednie odpływają w głąb. Ostatnie sekundy pasma jako krajobraz — nośna, która się pojawia i znika, to grzbiet, a nie drgająca linia. Siatka i podtrzymanie szczytów należą do płaskiej linii i nie są na nim rysowane.

topbar-how-quickly-spectrum-line-follows = Jak szybko linia widma nadąża za pasmem. Wolniej uśrednia więcej ramek: spokojniejsza linia, a słaba nośna stojąca w miejscu wystarczająco długo staje się czytelna. Nie dotyczy wodospadu — jego wiersze dostają każdą ramkę.

topbar-show-waterfall = POKAŻ WODOSPAD

topbar-draw-scrolling-waterfall-below-spectrum = Rysuj przewijany wodospad pod widmem. Po wyłączeniu linia widma zajmuje całą wysokość.

topbar-how-fast-waterfall-scrolls-lines = Jak szybko przewija się wodospad, w liniach na sekundę: Wolno 5, Średnio 28, Szybko 56, Szybciej 112, Najszybciej 224. Silnik sam je taktuje, więc dwie najszybsze to prawdziwe szczegóły, a nie ta sama linia narysowana dwa razy — o ile odbiornik nadąży: linia nie pokaże więcej niż jednej transformaty, a wąski odbiornik daje ich tylko kilkadziesiąt na sekundę. Kosztem jest historia, bo wodospad trzyma stałą liczbę linii — 73 sekundy przy Średnio, 9 przy Najszybciej.

topbar-decode-labels = ETYKIETY DEKODÓW

topbar-mark-every-decoded-station-waterfall = Zaznaczaj każdą zdekodowaną stację na wodospadzie jej znakiem, na częstotliwości, na której była słyszana — FT8, FT4 i inne tryby szczelinowe. Dobre otwarcie daje ich trzydzieści na szerokość dwa razy na minutę, na śladach, które czytasz; wyłącz je, a wodospad pokaże samo pasmo. Lista dekodów obok nadal ma każdy znak.

topbar-switch-3d-set = Włącz 3D, żeby to ustawić

topbar-how-3d-spectrum-drawn-only = Jak rysowane jest widmo 3D. Różni się tylko kształt — oba sposoby pokazują te same widma i oba zasłaniają to, co za nimi, więc silny sygnał z przodu stoi nad pasmem, które zasłania.

topbar-lines = LINIE

topbar-one-trace-per-remembered-spectrum = Jedna linia na każde zapamiętane widmo, w kolorze płaskiej linii, każda zasłania te za sobą. Kształt bez poziomów, i wybór, gdy chodzi o kształt — kosztuje trochę więcej niż pełna powierzchnia, a nie mniej, bo rysuje tę samą powierzchnię, a potem obrysowuje każdy grzbiet.

topbar-solid = PEŁNA

topbar-filled-surface-coloured-waterfall-s = Wypełniona powierzchnia w kolorach palety wodospadu, więc poziom widać i w kolorze, i w wysokości, a obie połowy panadaptera zgadzają się, jak wygląda silny sygnał. Paletę zmienisz w Ustawienia › Wyświetlanie.

topbar-how-fast-3d-spectrum-flows = Jak szybko widmo 3D odpływa w głąb, w wierszach na sekundę: Wolno 6, Średnio 12, Szybko 24, Szybciej 48. Powierzchnia ma stałą liczbę wierszy w głąb, więc to też jest ilość czasu, którą trzyma. Wolniej to dłuższa pamięć i pełznąca powierzchnia; szybciej to krótsza, ruchliwa. Wodospad ma własną szybkość przewijania, poniżej.

topbar-how-many-columns-panadapter-waterfall = Iloma kolumnami rysowany jest panadapter i jego wodospad. Auto sprawdza grafikę tego komputera i rozmiar panadaptera i wybiera najwięcej, ile udźwignie — ekran 4K chce 4096. Każda kolumna to bajt w każdej ramce, więc klient połączony ze zdalną stacją płaci za szczegóły na swoim łączu: 4096 kolumn przy 60 kl./s to około ćwierć megabajta na sekundę, dwa razy więcej niż standardowa szerokość.

topbar-read-machine-screen-take-most = Sprawdź ten komputer i ten ekran, weź najwięcej, ile udźwigną, i dostosowuj się, gdy się zmienią

topbar-width-force-right-now-whatever = Szerokość obowiązująca teraz, niezależnie od tego, o co prosi wiersz powyżej

topbar-keep-floor-ceiling-set-best = Utrzymuj podłogę/sufit ustawione dla najlepszego kontrastu wodospadu — płynnie dopasowywane po zmianie pasma, po przesunięciu lub zoomie i gdy poziomy dryfują. Włącz, żeby dopasować od razu; wyłącz, żeby zostawić poziomy tam, gdzie je ustawiłeś.

topbar-keep-tuned-frequency-middle-panadapter = Utrzymuj strojoną częstotliwość na środku panadaptera: okno przesuwa się pod częstotliwością, zamiast przeskakiwać o całą szerokość, gdy wystroisz się poza brzeg. Włącz, żeby wyśrodkować od razu; wyłącz, żeby przesuwać i powiększać dowolnie.

topbar-ceil = sufit{" "}

topbar-fft-size = ROZMIAR FFT

topbar-scroll-waterfall-upwards-newest-row = Przewijaj wodospad w górę — najnowszy wiersz na dole (V)

topbar-logbook-all-qsos-digital-manual = Dziennik łączności — wszystkie QSO (cyfrowe + ręczne)

topbar-award-tracking-dxcc-was-waz = Dyplomy — DXCC / WAS / WAZ / lokatory

topbar-band-conditions-published-forecast-beside = Warunki na pasmach — opublikowana prognoza obok tego, co naprawdę słychać na każdym paśmie

topbar-satellite-qo-100-beacon-calibration = Satelita — trwa kalibracja na beaconie QO-100

topbar-satellite-doppler-tracking-qo-100 = Satelita — śledzenie Dopplera i kalibracja na beaconie QO-100

topbar-ism-band-devices-decoding-now = Urządzenia pasma ISM — dekodowanie trwa, niezależnie od tego, czy to okno jest otwarte. Wyłącz je przyciskiem DECODING w oknie.

topbar-ism-band-devices-weather-sensors = Urządzenia pasma ISM — czujniki pogodowe, liczniki i automatyka domowa słyszane w okolicy

topbar-public-sdrs-internet-browse-kiwisdr = Publiczne SDR w internecie — przeglądaj katalogi KiwiSDR i SpyServer i otwórz któryś jako radio

topbar-winlink-radio-email = Poczta radiowa Winlink

topbar-memory-channels = Kanały pamięci

topbar-scanner-stopped-signal = Skaner — zatrzymany na sygnale

topbar-scanner-running = Skaner — pracuje

topbar-scan-memory-channels-frequency-range = Skanuj kanały pamięci albo zakres częstotliwości

topbar-grid-tracker-worked-maidenhead-squares = Lokatory — zrobione kwadraty Maidenhead na mapie, razem z tym, co słychać

topbar-settings-device-gains-antennas-audio = Ustawienia — wzmocnienia urządzenia, anteny, urządzenia audio

topbar-user-manual-f1 = Instrukcja (F1)

topbar-range-was-typed-settings-radio = Ten zakres wpisano w Ustawienia ▸ Radio ▸ Zakres RX, a nie podało go radio. Poszerz go albo wyczyść pole, żeby używać tego, co urządzenie mówi o sobie.

topbar-what-device-reports-about-itself = Tak urządzenie samo o sobie mówi. Jeśli radio obejmuje to pasmo, wpisz jego prawdziwy zakres w Ustawienia ▸ Radio ▸ Zakres RX.

topbar-band = PASMO

topbar-mode = TRYB

topbar-chip-log = LOG

topbar-chip-awards = DYPLOMY

topbar-chip-bands = PASMA

topbar-chip-sat = SAT

topbar-chip-ism = ISM

topbar-chip-mail = POCZTA

topbar-chip-mem = PAM

topbar-chip-scan = SKAN

topbar-chip-hfdl = HFDL

topbar-chip-grid = LOKATORY

topbar-changed-agc = AGC

topbar-changed-squelch = blokada szumów

topbar-changed-auto-notch = auto-notch

topbar-changed-stereo = stereo

topbar-changed-binaural = binauralny

topbar-mode-defaults =
    Powrót do ustawień domyślnych { $mode }. Zmienione względem nich: { $changed }.

    Kliknij, żeby je przywrócić. Wracają własne wartości { $mode }, a to, co ustawiłeś tutaj, zostanie zapomniane.

settings-general-swr-tune-limit = (strojenie: { $limit }:1)

topbar-smeter-hover =
    { $reading }

    Kliknij, żeby zmienić wygląd miernika: { $faces }

topbar-step-down = W dół { $step }

topbar-step-up = W górę { $step }

topbar-repeater-shift-hover = Przesunięcie przemiennika { $shift } — odbiór na { $rx }, nadawanie na { $tx } MHz{ $auto }

topbar-tone-and-burst = Nadawany { $tone } pod głosem i impuls 1750 Hz o długości { $ms } ms na początku każdego nadawania

topbar-tone-under-voice = Nadawany { $tone } pod głosem

topbar-burst-every-over = Impuls 1750 Hz o długości { $ms } ms na początku każdego nadawania

topbar-match-tx = JAK TX ({ $tone })

topbar-decimation-on = Decymacja na wejściu: odbiornik dostaje środkową 1/{ $n } z { $msps } Msps, które to radio przesyła — { $span } — a reszta jest odrzucana, zanim cokolwiek dotrze do odbiornika.

topbar-decimation-off = Decymacja na wejściu wyłączona: odbiornik widzi całe { $span }, które to radio przesyła.

topbar-decimation-hint =
    { $what }

    Węższy zakres to dokładniejszy wodospad, niższy poziom szumów (3 dB przy każdym zmniejszeniu o połowę) i mniejsze obciążenie procesora — kosztem pasma po obu stronach. Częstotliwość i tak stroi się wszędzie; radio przesuwa swój LO za nią.

    Kliknij, żeby przełączać: wył. / 2 / 4 … { $max }.

topbar-rx-gain-hint = Wzmocnienie RX na wejściu ({ $stage }). Za dużo przesteruje przetwornik ADC odbiornika i rozmaże fałszywe sygnały po całym paśmie; za mało — i odbiornik głuchnie.

topbar-rx-gain-stages =
    {""}

    To radio ma { $n } stopni wzmocnienia RX — pozostałe są w Ustawienia → Urządzenie.

topbar-passband-now =
    {""}

    Moc w paśmie przepustowym wynosi teraz { $dbfs } dBFS.

topbar-squelch-hint =
    Wycisza dźwięk poniżej tej mocy w paśmie przepustowym odbioru, w dBFS. W lewo — otwarte.{ $level } Ustaw powyżej szumu i poniżej sygnału.

    Strumień, który przychodzi już z własnym AGC radia — na przykład 12 kHz IF Icoma — leży na tej skali dużo wyżej niż surowe pasmo podstawowe SDR, dlatego suwak sięga pełnej skali.

    Kliknij, żeby przełączać siłę: Low / Med / High / Off. Silnik jest w wierszach poniżej.

topbar-recording-both = Nagrywanie { $audio } i { $iq }

topbar-recording-audio = Nagrywanie dźwięku do { $audio }

topbar-recording-iq = Nagrywanie I/Q do { $iq }

topbar-auto-record-armed = Auto-nagrywanie uzbrojone: plik na każdą transmisję, zamykany po { $secs } s ciszy

topbar-rds-hover = RDS: { $ps }. Kliknij, żeby zobaczyć dane stacji

topbar-drm-hover = DRM: { $service }. Kliknij, żeby zobaczyć szczegóły audycji

topbar-drm-no-codec = DRM: { $summary } — złapany, ale jego dźwięku { $codec } nie da się tu zdekodować. Kliknij, żeby zobaczyć, czego brakuje

topbar-drm-state = DRM: { $summary } — kliknij, żeby zobaczyć stan dekodera

topbar-hd-hover = HD Radio: { $station }. Kliknij, żeby zobaczyć szczegóły audycji

topbar-hd-state = HD Radio: { $summary } — kliknij, żeby zobaczyć stan dekodera

topbar-binaural-preset = { $preset } w każdym uchu — { $lo } … { $hi } Hz, obie wstęgi

topbar-nr-hover =
    Redukcja szumów: { $strength } — { $engine }

    Kliknij, żeby zmienić silnik albo siłę

topbar-clipping = Nagrywanie klipu { $span } — naciśnij ponownie, żeby zacząć od nowa

topbar-record-clip = Nagraj { $span } i zatrzymaj — klip do dołączenia do raportu odbioru

topbar-starting-clip = rozpoczynam klip { $span }…

topbar-stops-in = zatrzyma się za { $time }

topbar-auto-record-hint = Nagrywaj każdą transmisję do osobnego pliku, zamykanego po { $secs } sekundach ciszy

topbar-recording-silence = nagrywanie · { $secs } s ciszy (zamknie przy { $hold })

topbar-tone-open = Odbierany { $tone }, czyli ton blokady — dźwięk otwarty

topbar-tone-closed = Odbierany { $heard }, ale blokada tonowa wymaga { $wanted } — dźwięk zostaje zamknięty

topbar-tone-heard = Odbierany CTCSS/DCS { $tone }

topbar-tone-nothing = Blokada tonowa { $tone }: nic pasującego nie jest odbierane

topbar-tone-use = UŻYJ { $tone }

topbar-sockets = Gniazda: { $sockets }

topbar-voice-keyer-tx = Nadawanie { $slot } — kliknij, żeby otworzyć nagrania głosowe

topbar-drive-uncal-gen = Ta częstotliwość, która nie leży w żadnym paśmie amatorskim, nie jest skalibrowana, więc ustawienie trafia do nadajnika w całości.

topbar-drive-uncal-band = { $band } nie jest skalibrowane, więc ustawienie trafia do nadajnika w całości.

topbar-drive-cal-gen = Ta częstotliwość, która nie leży w żadnym paśmie amatorskim, ma kalibrację { $trim } dB, więc to samo ustawienie daje tutaj o { $diff } dB { $more ->
        [less] mniej
       *[more] więcej
    } w eterze niż na nieskalibrowanym paśmie.

topbar-drive-cal-band = { $band } ma kalibrację { $trim } dB, więc to samo ustawienie daje tutaj o { $diff } dB { $more ->
        [less] mniej
       *[more] więcej
    } w eterze niż na nieskalibrowanym paśmie.

topbar-drive-hover =
    Jak mocno wysterowany jest nadajnik. W radiu, które sdroxide samo moduluje, skaluje zmodulowane próbki; w radiu z własną regulacją mocy to ułamek mocy znamionowej, o który prosimy radio.

    { $trim }

    Ustawienia → Radio → Wysterowanie nadajnika dla pasm.

topbar-cessb-hover =
    SSB z kontrolowaną obwiednią: więcej średniej mocy przy tym samym szczycie, bez rozprysków — trzy, cztery decybele pozornej głośności po drugiej stronie. Ile decybeli głos wysterowuje procesor; 0 to wyłączone, 6 to rozsądna pierwsza próba. Nie zmienia Wysterowania.

    Teraz: { $now }

topbar-waterfall-rate = { $rows } wierszy na sekundę — { $seconds } sekund pasma

topbar-detail-auto-columns = { $n } kolumn, tyle ile wybrałoby tu Auto

topbar-n-columns = { $n } kolumn

topbar-fft-bins-whole = { $n } binów na cały strumień — jeden na kolumnę albo gęściej

topbar-fft-bins-pooled = { $n } binów zebranych w { $cols } kolumn panadaptera: ostrzejsze sygnały, a nie więcej sygnałów

topbar-sat-locked = Satelita — zablokowany na { $name }

topbar-filter-edges = { $lo } … { $hi } Hz od nośnej

topbar-filter-isb = Filtr odbioru: { $width } Hz w każdym uchu ({ $edges }). Dwie wstęgi ISB to osobne transmisje, więc szerokość to szerokość jednej z nich.

topbar-filter-width = Filtr odbioru: szerokość { $width } Hz ({ $edges }).

topbar-filter-hint =
    { $what }

    Kliknij, żeby zobaczyć szerokość, obie granice i presety tego trybu jako liczby — uchwyty panadaptera ustawiają pasmo na oko, a tutaj wpisuje się dokładną wartość.

topbar-band-outside-range =
    { $band } jest poza zakresem odbioru tego radia ({ $ranges } MHz).

    { $why }

topbar-band-forecast = { $band }: { $verdict } ({ $time ->
        [day] dzień
       *[night] noc
    }) — prognoza HAMQSL.com na podstawie indeksów słonecznych, a nie pomiar Twojej własnej trasy.

topbar-squelch-open = otwarta

topbar-off = wył.

topbar-recording = nagrywanie

topbar-sql = sql

topbar-stations = stacje

topbar-caption-reaction = reakcja

topbar-caption-scroll = przewijanie

topbar-caption-surface = powierzchnia

topbar-caption-flow = przepływ

topbar-caption-detail = szczegóły

topbar-floor = dno

pane-aircraft = SAMOLOTY

pane-chart = WYKRES

pane-chat = CZAT

pane-decodes = DEKODOWANIA

pane-files = PLIKI

pane-heard = SŁYSZANE

pane-image = OBRAZ

pane-map = MAPA

pane-messages = WIADOMOŚCI

pane-monitor = MONITOR

pane-panel = PANEL

pane-qso = QSO

pane-reading = ODCZYT

pane-receive = ODBIÓR

pane-saved = ZAPISANE

pane-send = WYŚLIJ

pane-spots = SPOTY

pane-stations = STACJE

pane-status = STATUS

pane-terminal = TERMINAL

pane-text = TEKST

pane-traffic = RUCH

pane-vessels = STATKI

pane-wfall = WODOSPAD

panels-save = {" "}ZAPISZ{" "}

panels-nothing-decoded-save = Nic nie zdekodowano do zapisania

panels-clear-rx = {" "}WYCZYŚĆ RX{" "}

panels-empty-receive-window-nothing-air = Opróżnij okno odbioru. Nic, co jest w eterze, się nie zatrzymuje.

panels-nothing-received-clear = Nic nie odebrano do wyczyszczenia

panels-save-what-panel-has-decoded = Zapisz do pliku to, co ten panel zdekodował

panels-prop = PROP

panels-shade-map-where-signals-are = Cieniuje mapę tam, gdzie sygnały naprawdę przechodzą, osobno dla każdego pasma. Każdy odbiór jest umieszczany w połowie swojej trasy — w miejscu jonosfery, które go odbiło — a nie przy dalekiej stacji, więc to mapa nieba, a nie tego, gdzie mieszkają krótkofalowcy. Zbudowana z tras, w których brała udział ta stacja, plus — gdy w Ustawienia → Spoty włączona jest sieć Reverse Beacon Network — z tego, co słyszą skimmery na świecie, co obejmuje pasma, na których to radio nie jest.

panels-night = NOC

panels-shade-where-sun-down-twilight = Cieniuje miejsca, gdzie Słońce zaszło, i zmierzch pomiędzy, żeby na mapie było widać szarą linię. Niskie pasma się wydłużają, a wysokie zamykają po nocnej stronie, a sama linia terminatora to miejsce, gdzie jest DX.

panels-all-bands = WSZYSTKIE PASMA

panels-every-band-once-one-hue = Wszystkie pasma naraz, każde w jednym kolorze — ogólne warunki.

panels-one-band = JEDNO PASMO

panels-one-band-cold-hot-blue = Jedno pasmo, od zimnego do gorącego: niebieski, zielony, żółty, czerwony.

panels-frequency-you-are-actually-working = Częstotliwość, na której naprawdę pracujesz: częstotliwość strojenia plus przesunięcie tonu obok niej. To trafia do logu — sama częstotliwość strojenia jest o tyle niższa.

panels-send-return = WYŚLIJ ENTEREM

panels-freq = ⇵ CZĘST.

panels-nothing-agreed-mode-save-your = Brak ustalonych częstotliwości dla tego trybu — zapisz własne poniżej.

panels-forget-saved-frequency = Zapomnij tę zapisaną częstotliwość

panels-dial-already-one-your-saved = Ta częstotliwość jest już jedną z Twoich zapisanych.

panels-dial-already-agreed-list-mode = Ta częstotliwość jest już na liście ustalonych dla tego trybu.

panels-decode-squelch-raise-stop-decoding = Blokada dekodowania — podnieś, żeby przestać dekodować szum

panels-message-repeats-long-transmit-held = Wiadomość powtarza się tak długo, jak trwa nadawanie — meteor złapie tę jej część, która akurat leci.

panels-w1abc-w9xyz-fn42 = W1ABC W9XYZ FN42

panels-tx = {"  "}TX ON{"  "}

panels-tx-2 = {"   "}TX{"   "}

panels-call-cq = {" "}WOŁAJ CQ{" "}

panels-nocall = BRAK ZNAKU

sstv-chunks-received-lit-still-missing = Odebrane fragmenty (jasne) i jeszcze brakujące (ciemne)

sstv-sstv = SSTV

sstv-auto = Auto

sstv-signal = Sygnał

sstv-station-sending-mode-sdroxide-does = Stacja nadaje w trybie, którego sdroxide nie obsługuje. Sygnał i strojenie są w porządku — po prostu nie ma dekodera dla tego trybu. Po Twojej stronie nie ma czego naprawiać.

sstv-listening = nasłuch…

sstv-callsign-last-station-sent-fsk = Znak, który ostatnia stacja wysłała jako FSK ID po swoim obrazku.

sstv-tx-slant = Pochylenie TX

sstv-transmit-clock-trim-ppm-remove = Korekta zegara nadawania (ppm), żeby usunąć pochylenie obrazka w dekoderze po drugiej stronie

sstv-reset-0-ppm = Resetuj do 0 ppm

sstv-fsk-id = FSK ID

sstv-send-your-callsign-tones-after = Wysyłaj swój znak tonami po każdym obrazku — identyfikację, którą czytają przemienniki SSTV i inne programy. Dodaje około 2,5 sekundy i nic nie wysyła, dopóki nie ustawisz znaku.

sstv-tx-lead = Wyprzedzenie TX

sstv-silence-sent-after-keying-before = Cisza wysyłana po włączeniu nadawania, a przed nagłówkiem obrazka i kodem VIS. Dekoder, który przegapi cokolwiek z tego nagłówka, nie pokaże obrazka wcale, więc to pokrywa czas między poproszeniem radia o PTT a faktycznym wyjściem w eter. 0 dla SDR, które kluczy natychmiast.

sstv-live = NA ŻYWO

sstv-waiting-picture = czekam na obrazek…

sstv-no-low-audio = brak / słaby dźwięk

sstv-received = ODEBRANE

sstv-reading-radio-s-pictures = Wczytuję obrazki radia…

sstv-decoded-pictures-collect-here = Tu zbierają się zdekodowane obrazki.

sstv-click-enlarge-right-click-delete = Kliknij, żeby powiększyć · prawy przycisk, żeby usunąć

sstv-delete-picture = Usuń ten obrazek

sstv-loading = wczytuję…

sstv-transmit = NADAWANIE

sstv-click-edit-slot-s-message = Kliknij, żeby edytować tekst tego miejsca · kliknij dwukrotnie, żeby wczytać obrazek

sstv-change-image = Zmień obrazek…

sstv-load-image = Wczytaj obraz…

sstv-clear = Wyczyść

sstv-empty-slot-s-picture-message = Opróżnij obrazek tego miejsca (tekst zostaje)

sstv-banner = Baner…

sstv-what-printed-across-top-every = Co jest drukowane u góry każdego obrazka wysyłanego przez tę stację

sstv-fetching-slot-s-picture = Pobieram obrazek tego miejsca…

sstv-load-image-into-slot = Wczytaj obrazek do tego miejsca →

sstv-drawn-slot-s-image = Rysowane na obrazku tego miejsca

sstv-abort-tx = {" "}PRZERWIJ TX{" "}

sstv-delete-picture-store = Usuń ten obrazek z magazynu

sstv-received-image = Odebrany obrazek

sstv-no-longer-store = już nie ma go w magazynie

sstv-loading-full-size = wczytuję pełny rozmiar…

sstv-save-picture = Zapisz obrazek…

sstv-delete-sure = Usunąć — na pewno?

sstv-click-again-delete-good = Kliknij ponownie, żeby usunąć na stałe

sstv-delete = Usuń…

sstv-image-banner = Baner obrazka

sstv-drawn-into-every-picture-station = Rysowany na każdym obrazku nadawanym przez tę stację, nad tekstem danego miejsca.

sstv-draw-banner = Rysuj baner

sstv-substituted-when-picture-composed = Podstawiane podczas składania obrazka:

sstv-top-left = Lewy górny

sstv-top-right = Prawy górny

sstv-colours = Kolory

sstv-strip-top-edge-fades-black = Pasek, przy górnej krawędzi — przechodzi w czerń albo w kolor gradientu poniżej

sstv-both-texts = Oba teksty

sstv-gradient = Gradient

sstv-fade = przejście do

sstv-fade-strip-top-colour-second = Przejście paska od koloru u góry do drugiego koloru zamiast do czerni.

sstv-text-outline = Obrys tekstu

sstv-draw-outline-around-banner-text = Rysuj obrys wokół tekstu banera, żeby był czytelny na pstrokatym lub jasnym pasku.

sstv-text-gradient = Gradient tekstu

sstv-fade-banner-text-colour-second = Przejście tekstu banera od jego koloru do drugiego koloru na szerokości obrazka.

sstv-rainbow-text = Tęczowy tekst

sstv-all-text-overriding-colours-above = cały tekst, zamiast kolorów powyżej

sstv-draw-every-text-picture-banner = Rysuj każdy tekst na obrazku — baner i wiadomość — jako poziomą tęczę, ignorując kolory powyżej.

sstv-message = Wiadomość

sstv-slot-message-s-text-colour = Kolor tekstu wiadomości tego miejsca

sstv-outline = obrys w kolorze

sstv-height = Wysokość

sstv-how-tall-strip-pixels-transmitted = Wysokość paska w pikselach nadawanego obrazka. Od niej zależy rozmiar tekstu — ramka SSTV ma tylko 320 pikseli szerokości, więc to wyższy baner sprawia, że po drugiej stronie da się go przeczytać.

sstv-reset = Resetuj

sstv-back-callsign-left-version-right = Przywróć znak z lewej i wersję z prawej

sstv-waiting-station-s-digital-mode = Czekam na wczytanie ustawień trybów cyfrowych stacji…

sstv-rifp = RIFP

sstv-size = Rozmiar

sstv-calling-frequency-draft-names = Częstotliwość wywoławcza podana w projekcie

sstv-encode = Kodowanie

sstv-how-picture-encoded-into-object = Jak obrazek jest kodowany w obiekcie przenoszonym przez RIFP. Auto próbuje każdego i wysyła najmniejszy.

sstv-try-every-encoding-send-smallest = Spróbuj każdego kodowania, wyślij najmniejsze (nigdy stratne)

sstv-gray = Szarość

sstv-grayscale-depth-rifp-s-raster = Głębia skali szarości. Raster RIFP jest z definicji w skali szarości — kolor nie ma miejsca w jego manifeście.

sstv-dither = Dithering

sstv-diffuse-quantisation-error-worth-below = Rozpraszaj błąd kwantyzacji — warto poniżej 8 bitów

sstv-caption = Podpis

sstv-sent-manifest-content-hint-shown = Wysyłany w manifeście jako opis zawartości i pokazywany przez odbiorców pod obrazkiem. Leci jako tekst — nie jest rysowany na obrazku.

sstv-what-picture = Co to za obrazek

sstv-repeat-data = Powtarzaj dane

sstv-send-every-data-frame-many = Wysyłaj każdą ramkę danych tyle razy. RIFP jest jednokierunkowy, bez próśb o naprawę, więc to jedyne odzyskiwanie, jakie ma odbiorca.

sstv-chunk = Fragment

sstv-payload-octets-per-data-frame = Oktety danych na ramkę danych (profil zaleca 192)

sstv-valid-frames-frames-failed-crc = Poprawne ramki, ramki z błędem CRC i kompletne zweryfikowane obrazki

sstv-no-transfer-progress = brak transferu w toku

sstv-forget-incomplete-transfer = Zapomnij ten niedokończony transfer

windows-recall = Przywołaj

windows-delete = Usuń

windows-edit-name-frequency-mode-antenna = Edytuj nazwę, częstotliwość, tryb, antenę i ustawienia przemiennika

windows-r = {" "}R

windows-repeater-shift-tone-1750-hz = Przesunięcie przemiennika, ton i impuls 1750 Hz zapisane z tym kanałem

windows-abandon-edit-escape = Porzuć edycję (Escape)

windows-save = ZAPISZ

windows-keep-changes-enter = Zachowaj zmiany (Enter)

windows-recall-channel-without-moving-antenna = Przywołaj ten kanał bez przełączania anteny

windows-antenna-switch-when-channel-recalled = Antena, na którą przełączyć po przywołaniu tego kanału. — zostawia tę, na której radio już jest.

windows-shift = Przesunięcie

windows-tone = Ton

windows-invert = ODWRÓCONY

windows-normal = NORMALNY

windows-dcs-polarity = Polaryzacja DCS

windows-open-every-over-tone-burst = Otwieraj każde nadawanie impulsem tonu, gdy ten kanał jest przywołany

windows-memories = Pamięci

windows-memory-name = nazwa pamięci

windows-store = Zapisz

windows-folder-name = nazwa folderu

windows-new-folder = Nowy folder

windows-import = IMPORTUJ

windows-read-channel-list-chirp-csv =
    Wczytaj listę kanałów z pliku CHIRP CSV (.csv) — eksport katalogu przemienników, tabelę kanałów morskich lub PMR albo cokolwiek innego, co CHIRP potrafi zapisać.

    Każdy kanał przynosi ze sobą częstotliwość, tryb, przesunięcie przemiennika i ton CTCSS lub DCS. Kanały, które już są na tej liście — ta sama częstotliwość, ten sam tryb — są pomijane, więc ponowny import zaktualizowanego katalogu dodaje to, co nowe, zamiast podwajać resztę.

windows-chirp-csv = CHIRP CSV

windows-export = EKSPORTUJ

windows-write-list-out-chirp-csv = Zapisz tę listę jako plik CHIRP CSV, do wgrania do ręczniaka albo na kopię zapasową.

windows-no-memories-yet = jeszcze brak pamięci

windows-drag-memory-onto-folder-file = przeciągnij pamięć na folder, żeby ją tam włożyć, a poniżej folderów, żeby ją wyjąć

windows-drop-here-unfile = upuść tutaj, żeby wyjąć z folderu

windows-sort = Sortuj

windows-order-they-were-stored = W kolejności zapisywania

windows-name-ignoring-case = Według nazwy, bez rozróżniania wielkości liter

windows-frequency = Według częstotliwości

windows-band-then-frequency-inside-each = Według pasma, a w każdym według częstotliwości

windows-descending-click-ascending = Malejąco — kliknij, żeby rosnąco

windows-ascending-click-descending = Rosnąco — kliknij, żeby malejąco

windows-delete-folder-memories-move-top = Usuń folder — jego pamięci przejdą na najwyższy poziom

windows-rename-folder = Zmień nazwę folderu

windows-empty-drop-memories-here = pusty — upuść tu pamięci

windows-voice-keyer = Nagrania głosowe

windows-rec-records-your-microphone-play = REC nagrywa z mikrofonu, ODTWÓRZ pozwala posłuchać nagrania, TX nadaje je w eter — tak samo jak klawisz numeryczny, pad MIDI albo send_voice_mem z rigctld.

windows-stop-store = Zatrzymaj i zapisz

windows-stop = STOP

windows-play = ODTWÓRZ

windows-stop-listening = Przestań słuchać

windows-nothing-recorded-slot = Nic nie nagrano w tym miejscu

windows-not-while-transmitting = Nie podczas nadawania

windows-listen-message-nothing-transmitted = Posłuchaj tej wiadomości — nic nie jest nadawane

windows-stop-transmitting = Przerwij nadawanie

windows-tune-active-switch-off-first = TUNE jest włączone — najpierw je wyłącz

windows-transmit-message = Nadaj tę wiadomość

windows-erase-recording = Skasuj to nagranie

windows-rade-message-encoded-digital-voice = RADE: wiadomość jest kodowana kodekiem cyfrowej fonii, dokładnie tak jak nadawanie na żywo.

panels-top-paths = góra ≈ { $n } tras

panels-no-agreed-frequency = Brak ustalonej częstotliwości dla { $mode } — otwórz, żeby zapisać tę, na której jesteś

panels-mode-frequencies-hint = { $n } częstotliwości dla { $mode } — wybranie jednej stroi radio, możesz też zapisać własne

panels-mode-frequencies = { $mode } · częstotliwości

panels-global-convention = Globalna konwencja, której plan pasm IARU Region { $region } nie przeznacza na wąskie dane — sprawdź swój plan pasm, zanim tu nadasz.

panels-outside-data-segment = Bursztynowe: poza segmentem danych Regionu { $region }.

panels-save-dial = ＋ Zapisz { $mhz } MHz

panels-save-dial-hint = Zapamiętaj tę częstotliwość dla { $mode } i odtąd ją tu podpowiadaj. Zapisywane na stacji, więc ma ją każdy ekran podłączony do tego radia.

panels-tr-period = Okres T/R { $period } s

panels-this-turn = Ta kolejka: { $into } s z { $slot }. Dekody pojawiają się na jej końcu i wtedy może zacząć się następne nadawanie.{ $mark }

panels-burst-mark = {" "}Znacznik pokazuje, gdzie kończy się nadawanie, po { $secs } s.

panels-tr-period-burst = Okres T/R { $slot } s, nadawanie { $burst } s

windows-n-channels = { $n } { $n ->
        [one] kanał
        [few] kanały
        [many] kanałów
       *[other] kanału
    }

windows-slot-n = Miejsce { $n }

windows-record-from-mic = Nagraj z mikrofonu (do { $max } s)

sstv-picture-too-big = Ten obrazek ma { $size } MB — limit to { $limit } MB.

sstv-auto-mode = Auto ({ $mode })

sstv-not-decoded = { $what } — niezdekodowany

sstv-last = ostatni: { $mode }

sstv-saved-where = Zdekodowane obrazki są zapisywane { $place } i zbierają się tutaj.

sstv-older-in-store = starszych w magazynie: { $n }

sstv-older-load-more = starszych: { $n } — wczytaj więcej

sstv-delete-picture-from = Usuń ten obrazek { $place }

sstv-rifp-profile = { $profile } · zajmuje ~{ $khz } kHz · częstotliwość to środek kanału

sstv-rifp-too-wide = ⚠ { $profile } zajmuje ~{ $khz } kHz — za szeroko na segment wąskopasmowy

sstv-rifp-no-frequency = RIFP nie przydziela częstotliwości, a sdroxide nada go tam, gdzie się wystroisz. Kanał { $khz } kHz mieści się tylko tam, gdzie dozwolona jest praca szerokopasmowa lub FM — { $segments } — a nie w segmencie wąskopasmowym, a już na pewno nie na KF. Nawet tam Twoje warunki pozwolenia mogą być węższe. To Ty jesteś operatorem; sprawdź swoje przepisy.

sstv-rifp-tx-frame = ● Ramka TX { $frame }/{ $frames } · zostało { $secs } s

sstv-rifp-sent-as = wysłane jako { $encoding } · { $octets } oktetów

sstv-rifp-rx-stats = ramek { $frames } · złych { $bad } · obrazków { $pictures }

sstv-rifp-session-idle = sesja { $session } · bezczynna { $secs } s

sstv-rifp-session-waiting = sesja { $session } · fragmenty trzymane, nadal czekam na manifest · bezczynna { $secs } s

sstv-store-on-radio = w radiu, w { $dir }

sstv-store-in = w { $dir }

sat-pass-profile = PROFIL PRZELOTU

sat-satellite = SATELITA

sat-satellites = SATELITY

sat-passes = PRZELOTY

sat-set-your-grid-passes-settings = Ustaw swój lokator, żeby liczyć przeloty (Ustawienia ▸ Ogólne).

sat-next = NASTĘPNY

sat-peak = SZCZYT ≥

sat-all-satellites = wszystkie satelity

sat-off-only-satellites-frequencies-file = Wyłączone: tylko satelity z zapisanymi częstotliwościami — te, przez które można pracować — i te, które sam wkleiłeś. Włączone: każdy satelita z listy, a z subskrypcją może ich być tysiące i wyszukiwanie chwilę trwa.

sat-no-passes-window-lower-peak = Brak przelotów w tym oknie. Obniż szczyt albo poszerz okno.

sat-length = DŁUGOŚĆ

sat-peak-2 = SZCZYT

sat-from-to = SKĄD → DOKĄD

sat-up-now = ● teraz nad horyzontem

sat-unlock = UNLOCK

sat-release-lock-dial-stays-where = Zwolnij blokadę; częstotliwość zostaje tam, gdzie jest

sat-azimuth = AZYMUT

sat-elevation = ELEWACJA

sat-range = ODLEGŁOŚĆ

sat-rate = ZMIANA

sat-downlink = DOWNLINK

sat-doppler-rx = DOPPLER RX

sat-uplink = UPLINK

sat-doppler-tx = DOPPLER TX

sat-no-pass-inside-next-48 = Brak przelotu w ciągu najbliższych 48 godzin nad Twoim QTH.

sat-elements-stale-corrections-suspended-until = ⚠ Elementy przestarzałe — korekcje wstrzymane do odświeżenia TLE

sat-doppler-correction-needs-iq-front = Korekcja Dopplera wymaga odbiornika IQ — radio CAT tylko śledzi

sat-rotator-not-connected = Rotor: niepodłączony

sat-doppler = DOPPLER

sat-apply-computed-correction-rx-tx = Stosuj obliczoną korekcję do RX i TX

sat-rotator = ROTOR

sat-steer-antenna-through-rotctld-client = Steruj anteną przez klienta rotctld (Ustawienia ▸ Serwery)

sat-name-norad = nazwa albo NORAD

sat-set-your-grid-passes-settings-2 = ustaw swój lokator, żeby liczyć przeloty (Ustawienia ▸ Ogólne)

sat-norad = NORAD

sat-pass = PRZELOT

sat-always-visible = zawsze widoczny

sat-not-here = niewidoczny stąd

sat-no-elements = brak elementów

sat-pick-satellite-see-links-lock = Wybierz satelitę, żeby zobaczyć jego łącza i zablokować się na nim.

sat-no-frequencies-file-one-add = Brak zapisanych częstotliwości dla tego satelity — dodaj je w Ustawienia ▸ TLE.

sat-link = ŁĄCZE

sat-downlink-mhz = DOWNLINK (MHz)

sat-uplink-mhz = UPLINK (MHz)

sat-mode = TRYB

sat-tune = TUNE

sat-set-dial-mode-link-no = Ustaw częstotliwość i tryb na to łącze — bez blokady i bez korekcji

sat-locked = {" "}ZABLOKOWANY{" "}

sat-lock = {" "}LOCK ON{" "}

sat-track-satellite-doppler-correction-rx = Śledź tego satelitę: korekcja Dopplera na RX i TX, uplink według transpondera, a widok 3D podąża za nim

scanner-scanner = Skaner

scanner-work-through-stored-memory-channels = Przechodź przez zapisane kanały pamięci

scanner-work-through-slice-band-channel = Przechodź przez wycinek pasma w siatce kanałów

scanner-stop = STOP

scanner-start = START

scanner-from = Od

scanner-step = Krok

scanner-mode = Tryb

scanner-range-empty-high-edge-has = Ten zakres jest pusty — górna granica musi być co najmniej jeden kanał powyżej dolnej.

scanner-skip-while-holding-pass-over = POMIŃ podczas zatrzymania, żeby od teraz omijać ten kanał

scanner-skipping = Pomijane

scanner-clear = WYCZYŚĆ

scanner-stop-passing-over-any-them = Przestań omijać którykolwiek z nich

scanner-stop-passing-over-channel = Przestań omijać ten kanał

scanner-no-memory-channels-stored-yet = Nie zapisano jeszcze kanałów pamięci — zapisz je w oknie PAM.

scanner-skip-channel-pass-over = POMIŃ kanał, żeby go omijać

scanner-skip = POMIŃ

scanner-look-all-channels-fall-inside = Szukaj wszystkich kanałów mieszczących się w jednym oknie odbiornika na tej samej transformacie, z której zrobiony jest panadapter, i stroj tylko na te, na których coś jest. Lista na jednym paśmie kosztuje wtedy jedno przestrojenie na okrążenie, niezależnie od długości, zamiast czasu ustalania na każdy kanał. Skan i tak słucha każdego kandydata przed zatrzymaniem, więc to, co go zatrzymuje, się nie zmienia — ale przegląd mierzy przez FFT, a nie przez filtr odbiornika, więc sprawdź próg, jeśli zacznie zatrzymywać się na niczym.

scanner-radio-hands-over-demodulated-audio = To radio przekazuje zdemodulowany dźwięk i nie ma własnego widma do przeszukania, więc jego skan pamięci i tak odwiedza każdy kanał.

scanner-fast = SZYBKO

scanner-read-list-off-spectrum-instead = odczytuj listę z widma zamiast odwiedzać każdy kanał

scanner-folders = Foldery

scanner-scan-every-folder-every-folder = Skanuj każdy folder, także każdy utworzony od teraz. Wybierz foldery, żeby skanować tylko je.

scanner-unfiled = Bez folderu

scanner-nothing-filed-under-folders-you = W wybranych folderach nic nie ma.

scanner-stops = Zatrzymuje się na

scanner-use-receiver-s-own-squelch = Używaj blokady szumów odbiornika, żeby skan zatrzymywał się dokładnie tam, gdzie otworzyłby się dźwięk

scanner-squelch-off-scan-will-stop = blokada szumów wyłączona — skan zatrzyma się na pierwszym, co zobaczy

scanner-channel-power-signal-has-reach = Moc w kanale, jaką musi osiągnąć sygnał, żeby zatrzymać skan

scanner-listens = Słucha przez

scanner-how-long-stay-candidate-before = Jak długo zostać na kandydacie przed oceną. Poniżej około jednej dziesiątej sekundy miernik poziomu nie zdąży się ustalić i słabe sygnały umykają

scanner-resumes = Wznawia

scanner-carry-once-signal-drops = Idź dalej, gdy sygnał zniknie

scanner-carry-after-fixed-time-regardless = Idź dalej po stałym czasie, niezależnie od sygnału

scanner-stay-until-you-press-next = Zostań, aż naciśniesz DALEJ

scanner-how-long-stay = Jak długo zostać

scanner-how-long-wait-after-signal = Jak długo czekać po zniknięciu sygnału

scanner-move-don-t-stop-channel = Idź dalej i nie zatrzymuj się więcej na tym kanale

scanner-next = DALEJ

scanner-move-now = Idź dalej teraz

bands-bands = PASMA

bands-daylight = ☀ DZIEŃ

bands-night = ☾ NOC

bands-no-forecast-yet-fetching-hamqsl = · brak jeszcze prognozy — pobieram z HAMQSL.com

bands-band = PASMO

bands-condx = WARUNKI

bands-paths = TRASY

bands-reach = ZASIĘG

bands-best = NAJLEPSZE

bands-ibp-beacons = BEACONY IBP

bands-meteor-showers = ROJE METEORÓW

bands-peak = SZCZYT

frame-acknowledge = Potwierdź

frame-dismiss = Zamknij

frame-reconnecting = Ponowne łączenie…

frame-not-connected = Nie połączono.

frame-reconnect-now = Połącz ponownie teraz

frame-transmit-lockout-disabled = ⚠ BLOKADA NADAWANIA WYŁĄCZONA

frame-engine-was-started-oob-tx = Ten silnik uruchomiono z --oob-tx. Blokada pasm amatorskich jest wyłączona: nadajnik zostanie włączony na każdej częstotliwości obsługiwanej przez sprzęt.

frame-transmitting-outside-your-licence-offence = Nadawanie poza Twoim pozwoleniem jest wykroczeniem w każdym kraju, który je wydaje. Kontynuuj tylko wtedy, gdy masz uprawnienia do częstotliwości, na których zamierzasz nadawać — pozwolenie MARS/CAP lub komercyjne, pozwolenie eksperymentalne albo sztuczne obciążenie.

frame-i-understand = {"  "}ROZUMIEM{"  "}

frame-restart-without-oob-tx-put = Uruchom ponownie bez --oob-tx, żeby przywrócić blokadę.

smeter-alc-how-hard-transmitter-being = ALC — jak mocno wysterowany jest nadajnik, w procentach maksimum, jakie może dać. 100 % to pełna skala, a nie pełna moc w watach: ile to jest na antenie, zależy od radia i od Wysterowania.

smeter-radio-reports-no-forward-power =


    To radio nie podaje mocy wyjściowej, więc liczba obok ALC to ponownie odczyt ALC, a nie waty.

smeter-no-swr-radio-has-no =


    Brak SWR: to radio nie ma mostka, żeby go zmierzyć, a sdroxide go nie wymyśli — może pokazać tylko to, co podaje samo radio. Radio z miernikiem SWR (przez CAT, TCI lub LAN) i płytka HPSDR wypełniają to pole; zwykły nadajnik SDR nie może.

smeter-no-signal-report-yet-receiver = Jeszcze brak odczytu sygnału — odbiornik nie przekazał wskazania miernika.

smeter-s9-73-dbm-each-s =


    S9 to −73 dBm, a każdy stopień S poniżej to 6 dB. Wartość w dBm jest tak uczciwa, jak kalibracja odbiornika — nieskalibrowany odbiornik podaje dBFS z etykietą dBm.

smeter-ovld-converter-into-rails-so =


    OVLD: przetwornik jest przesterowany, więc pokazany poziom zaniża sygnał. Zmniejsz wzmocnienie na wejściu.

smeter-table-held = , tabela zatrzymana

smeter-ps = PS --

multi-tx = ● TX

multi-link = Power

multi-mute-radio-s-audio = Wycisz dźwięk tego radia

multi-close-radio-s-split-view = Zamknij podzielony widok tego radia

multi-open-radio-split-view-own = Otwórz to radio we własnym podzielonym widoku

multi-already-open-another-split-view = Już otwarte w innym podzielonym widoku

multi-show-radio-here = Pokaż to radio tutaj

multi-add-radio-computer-settings-radio = Dodaj radio na tym komputerze (Ustawienia → Radio, żeby dodać radio na stacji)

multi-add-radio = Dodaj radio

multi-asked-station-another-radio = Poproszono stację o kolejne radio…

multi-client-cannot-open-connection = Ten klient nie może otworzyć połączenia.

widgets-free-text = wolny tekst

widgets-hashed-callsign-not-yet-heard = znak zakodowany skrótem, jeszcze nie usłyszany w całości

widgets-entity-unknown = nieznany kraj DXCC

widgets-band = to pasmo

widgets-new-entity-never-worked-any = Nowy kraj DXCC — nigdy nie zrobiony, na żadnym paśmie

widgets-new-grid-square = Nowy lokator

widgets-not-worked-before = Wcześniej nie zrobiony

widgets-worked-before-but-not-band = Zrobiony wcześniej, ale nie na tym paśmie

widgets-call-queue = W kolejce wywołań

widgets-image = Obraz

specview-waiting-spectrum = czekam na widmo…

specview-hounds = HOUNDS

spectrum-window-has-no-gpu-renderer = To okno nie ma renderera GPU, więc wodospad zostaje w standardowej szerokości.

spectrum-machine-drawing-without-gpu-every = Ten komputer rysuje bez GPU — każda kolumna wodospadu to praca procesora, który już dzieli się nią z radiem.

spectrum-window-renders-through-opengl-which = To okno rysuje przez OpenGL, czyli ścieżkę zgodności sdroxide — Raspberry Pi, starszy układ graficzny albo przeglądarka bez WebGPU. Szerszy wodospad nie jest tam wart utraty płynności.

spectrum-wider-than-renderer-can-draw = Szerzej, niż ten renderer potrafi narysować.

bands-peak-date = { $day } { $month ->
        [1] sty
        [2] lut
        [3] mar
        [4] kwi
        [5] maj
        [6] cze
        [7] lip
        [8] sie
        [9] wrz
        [10] paź
        [11] lis
       *[12] gru
    }

bands-forecast-hamqsl-com-old = · prognoza z HAMQSL.com, wiek { $value }

bands-ncdxf-iaru-next-beacon-s = NCDXF/IARU · następny beacon za { $now } s

bands-radiants-placed = radianty liczone dla { $lat }°, { $lon }°

bands-zhr = ZHR { $zhr }

bands-radiant = radiant { $alt_deg }° { $az_deg }

bands-radiant-down = radiant pod horyzontem ({ $alt_deg }°)

    Radiant nad horyzontem oznacza, że ślady mogą do Ciebie dotrzeć; szybki rój zostawia dłużej żyjące zjonizowane ślady do łączności meteorowych na 6 m i 2 m oraz krótkie otwarcia na 10 m.

frame-re-enables-transmit-after-1 = Ponownie włącza nadawanie po { $swr }:1. Najpierw sprawdź antenę: jeśli usterka nadal jest, następne nadawanie też zostanie przerwane.

frame-reconnecting-s = Ponowne łączenie za { $value } s…

widgets-cq-zone-itu-zone = { $continent } · strefa CQ { $cq_zone } · strefa ITU { $itu_zone }

widgets-new-entity = Nowy kraj DXCC na { $band_label }

widgets-worked-before = Zrobiony wcześniej na { $band_label }

widgets-calling-cq-includes-you = Woła CQ { $target } — to obejmuje Ciebie

widgets-calling-cq-not-aimed-you = Woła CQ { $target } — nie do Ciebie

sat-utc-local = { $unix } UTC ({ $offset } czasu lokalnego)

sat-aos = AOS { $rise_unix } { $rise_unix2 }

sat-los = LOS { $set_unix } { $set_unix2 }

sat-above-horizon = { $rise_unix } nad horyzontem

sat-min = za { $value } min

sat-h-min = za { $value } h { $value2 } min

sat-searching = szukam… { $next } z { $entries }

sat-locked-2 = ● ZABLOKOWANY — { $t }

sat-pass-until-max = Przelot do { $set_unix } · maks. { $max_el }°

sat-next-pass-rises-max = Następny przelot { $rise_unix } { $rise_unix2 } ({ $now }) · wschodzi { $rise_az }° { $rise_az2 } · maks. { $max_el }°

sat-rigctld-client-connected-satellite-software = ⚠ { $clients } { $clients ->
        [one] klient rigctld podłączony
        [few] klienci rigctld podłączeni
        [many] klientów rigctld podłączonych
       *[other] klienta rigctld podłączonego
    } — program satelitarny sterujący tam częstotliwością skorygowałby Dopplera podwójnie

sat-rotator-antenna-az-el = Rotor: antena na az { $az }° el { $el }°

sat-rotator-2 = Rotor: { $error }

sat-up-now-2 = ● teraz nad horyzontem, { $el }°

sat-inv = { $mode } · odwr.

sat-norad-2 = NORAD { $norad_id }

scanner-holding-mhz = zatrzymany na { $here } MHz

scanner-scanning-mhz = skanuje · { $here } MHz

spectrum-renderer-will-not-hold-texture = Ten renderer nie utrzyma tekstury szerszej niż { $max_texture_dim } pikseli.

multi-radio = Radio { $n }

multi-could-not-add-radio = Nie udało się dodać radia: { $error }

multi-was-closed-station = { $value } zostało zamknięte na stacji.

multi-could-not-open = Nie udało się otworzyć { $peer }: { $error }

multi-has-tab-own-now = { $value } ma teraz własną kartę.

smeter-forward-power-w-measured-radio =
    {""}

    Moc wyjściowa — { $w } W, zmierzona własnym czujnikiem radia.

smeter-po-radio-s-own-power =
    {""}

    PO — własny miernik mocy wyjściowej radia, { $clamp } % jego pełnej skali. Położenie wskazówki tak, jak podaje je radio, a nie skalibrowane waty; obserwuj, czy spada, gdy Wysterowanie stoi w miejscu.

smeter-swr-1-match-antenna-presenting =
    {""}

    SWR — { $swr }:1, dopasowanie anteny zmierzone przez radio. Poniżej 2:1 nic szczególnego; powyżej 3:1 skala robi się czerwona.

smeter-received-signal-strength-s9-db = Siła odbieranego sygnału: S9 + { $over } dB ({ $s_dbm } dBm w paśmie przepustowym).

smeter-received-signal-strength-s-dbm = Siła odbieranego sygnału: S{ $value } ({ $s_dbm } dBm w paśmie przepustowym).

smeter-radio-reports-c =
    {""}

    Radio podaje { $t } °C.

smeter-ps-puresignal-correcting-db-compression =
    {""}

    PS — PureSignal koryguje { $correction_db } dB kompresji{ $held } (sprzężenie pokrywało się z nadawaniem na poziomie { $score }).

smeter-ps-puresignal-switched-but-has =
    {""}

    PS −− — PureSignal jest włączony, ale nie znalazł nadawanego sygnału w torze sprzężenia (najlepsze dopasowanie { $score }), więc nadajnik idzie bez korekcji. Sprawdź, czy próbka sygnału z wyjścia wzmacniacza naprawdę dociera do wejścia odbiorczego, którego przełącznik T/R nie odcina przy nadawaniu, i czy jej tłumik jej nie połyka. Pętla słucha tylko tego odbiornika — sprzęgacz podłączony do drugiego odbiornika (RX2, ADC2) nigdy nie jest czytany jako sprzężenie.

specview-rit-hz = RIT { $hz } Hz

specview-xit-hz = XIT { $hz } Hz

sstv-bit-octets-chunks-first-pass = { $from } · { $filename } · { $width }×{ $height } { $bits_per_pixel }-bit · { $media_type } / { $content_encoding } · { $encoded_size } oktetów w { $chunk_count } fragmentach ({ $chunks_first_pass } za pierwszym przebiegiem) · sesja { $session }

sstv-baud-cpfsk-hz-khz-occupied = { $value } — { $symbol_rate } bodów CPFSK, ±{ $deviation_hz } Hz, zajmowane pasmo { $bandwidth_hz } kHz

sat-in-seconds = za { $s } s

mode-control-cat = CAT

mode-control-radio = Sterowane przez radio

panadapter-tap-antenna = Antena (wspólna z radiem)

panadapter-tap-if-output = Wyjście p.cz. radia

panadapter-audio-attached = Podłączony odbiornik

panadapter-audio-transceiver = Transceiver

agc-mode-off = Off

agc-mode-slow = Slow

agc-mode-med = Med

agc-mode-fast = Fast

memory-sort-name = Nazwa

memory-sort-freq = Częst.

memory-sort-band = Pasmo

memory-sort-stored = Zapis

nr-level-off = Wył.

nr-level-low = Niska

nr-level-medium = Średnia

nr-level-high = Wysoka

nr-level-rnn-low = RNN niska

nr-level-rnn-med = RNN średnia

nr-level-rnn-high = RNN wysoka

nr-level-spec-low = SPEC niska

nr-level-spec-med = SPEC średnia

nr-level-spec-high = SPEC wysoka

nr-level-nr2-low = NR2 niska

nr-level-nr2-med = NR2 średnia

nr-level-nr2-high = NR2 wysoka

nr-level-df-low = DFNR niska

nr-level-df-med = DFNR średnia

nr-level-df-high = DFNR wysoka

nr-strength-low = Niska

nr-strength-med = Średnia

nr-strength-high = Wysoka

scan-kind-memories = PAM

scan-kind-range = ZAKRES

scan-resume-carrier = NOŚNA

scan-resume-timed = CZAS

scan-resume-manual = RĘCZNIE

wheel-action-zoom = Zoom

wheel-action-tune = Strojenie

wheel-action-none = Nic

windows-chip-del = USUŃ

windows-chip-edt = EDYTUJ

windows-chip-ren = NAZWA

windows-chip-rec = REC

windows-name-hint = nazwa

windows-waterfall-marks = Wodospad

windows-stacked = w stosie

extras-title = DODATKI

extras-receivers = Odbiorniki

extras-dab-hint = Radio cyfrowe DAB / DAB+ — odtwarzacz otwiera się pod wodospadem

extras-aircraft-watch-hint = SAMOLOTY — samolot z Twojej listy obserwowanych jest w eterze; otwórz widok obserwowanych

extras-aircraft-hint = SAMOLOTY — mapa tego, co słyszy radio: samoloty i radiosondy, w oknie, które można odłączyć

extras-radio-hint = RADIO CLASSIC — klasyczny wygląd radia do słuchania radiofonii: pasma, pamięci, nazwa stacji i RadioText. W trybach fonicznych dokuje się pod wodospadem; Ustawienia → Odłączane umieszcza je w oknie

extras-antenna = ANTENA

extras-antenna-hint = ANTENA (eksperymentalne/beta) — długości do cięcia, impedancja w punkcie zasilania i charakterystyka typowych anten drutowych, pionowych i Yagi

panels-sensitivity = Czułość

settings-audio-your-audio = Twój dźwięk

settings-audio-your-audio-why = Głośniki, z których słuchasz, i mikrofon, przez który wychodzi Twój głos. Należą do tego komputera, a nie do żadnego radia, więc są te same, niezależnie od tego, na którym radiu pracujesz.

settings-audio-browser-note = Urządzenia dźwiękowe wybiera się tu w przeglądarce, nie w tym oknie — strona prosi przeglądarkę o głośniki i mikrofon. Ustawienia karty dźwiękowej samej stacji, dalej na tej stronie, nadal obowiązują.

settings-audio-speakers = Głośniki

settings-audio-channels-hint = Do których kanałów głośnika trafia odbierany dźwięk. Lewy lub prawy wycisza drugi, żeby słyszeć tylko po jednej stronie.

settings-audio-microphone-note = Mikrofon niesie Twój głos, gdy radio jest kluczowane dźwiękiem (MCW) albo VOX. Jeśli Twoje radio kluczuje się przez CAT, mikrofon w ogóle nie jest używany do nadawania i ten wiersz nic nie zmienia.

settings-audio-leveler = Wyrównuj głosy

settings-audio-leveler-why = Doprowadza każdego korespondenta do tej samej głośności, zarówno analogowo, jak i w zdekodowanej fonii cyfrowej, żeby słaba stacja nie ginęła, a głośna nie ogłuszała. Tylko tryby foniczne (FM, AM, SSB); pokrętło głośności nadal ustawia, jak głośno to jest.

settings-audio-leveler-on = Ta sama głośność dla każdej stacji

settings-audio-air-gaps = Cichsze przerwy między słowami w lotniczym AM

settings-audio-air-gaps-why = Ścisza to, co kokpit zostawia na nośnej między słowami (silnik, wiatr), o około 5 dB. Słychać, jak wzmocnienie otwiera się i zamyka wokół słów; domyślnie wyłączone.

settings-audio-air = Lotnicze AM

settings-audio-air-why = Dwa sposoby obróbki głosu z samolotów w AM (108-137 MHz i 225-400 MHz). Każdy działa od razu, więc można je porównać na tej samej transmisji.

settings-audio-air-rumble = Usuń dudnienie silnika pod głosem

settings-audio-air-rumble-why = Filtr górnoprzepustowy poniżej pasma 300-2500 Hz, w którym samolot nadaje mowę: buczenie silnika i śmigła z kokpitu znika, głos zostaje. Domyślnie włączone.

settings-audio-stream-out = Wysyłaj dźwięk na zewnątrz

settings-audio-stream-out-why = Wysyła to, co odbiera to radio, do innego programu przez sieć — dekodera, nagrywarki, drugiego komputera — z pominięciem karty dźwiękowej.

settings-audio-send-to-hint =
    `host:port`. Mono, 16 bitów, z częstotliwością odbioru, jeden datagram na blok dźwięku, i jest to dźwięk **z odczepu nagrywania**: głośność AF, WYCISZ i nadawanie na niego nie wpływają, bo zewnętrzny dekoder potrzebuje radia, a nie poziomu Twoich słuchawek.
    
    Adres numeryczny, nie nazwa hosta. Puste — wyłączone.

settings-audio-send-to-note = `127.0.0.1:7355` wysyła do innego programu na tym komputerze; własny adres tego komputera wysyła przez sieć.

settings-audio-radio-audio = Dźwięk tego radia

settings-audio-radio-audio-why = Karta dźwiękowa między tym radiem a tym komputerem. Należy do radia, a nie do komputera: dwa radia tutaj mogą dzielić komputer i nadal potrzebować różnych kart, więc te ustawienia zostają przy radiu, z którego otworzono Ustawienia.

settings-audio-no-cards-yet = Ten komputer jeszcze nie zgłosił swoich kart dźwiękowych. Nazwy można wpisać poniżej; lista pojawi się, gdy urządzenia zostaną odpytane.

settings-audio-rescan = Wyszukaj ponownie karty dźwiękowe

settings-audio-rescan-hint =
    Zapytaj komputer jeszcze raz, jakie ma karty dźwiękowe. Nic nie jest otwierane, więc można to nacisnąć podczas odbioru.
    
    Użyj tego po podłączeniu kodeka. Nie otwiera ponownie radia — to robi Zastosuj / połącz ponownie na karcie Radio — i nie naprawi karty, której nazwę zmienił serwer dźwięku; to jest zgłaszane przy radiu.

settings-audio-from-radio = Z radia

settings-audio-to-radio = Do radia

settings-audio-radio-note = { "*" }*Z radia** to to, co wysyła Twoje radio — wyjście dźwięku USB albo gniazdo słuchawkowe odbiornika podłączone do wejścia liniowego karty dźwiękowej. **Do radia** to to, czego radio słucha jako Twojego głosu, i zarazem sposób, w jaki program kluczuje radio dźwiękiem: zostaw puste, a użyty zostanie własny mikrofon radia, jeśli go ma.

settings-audio-recording = Nagrywanie

settings-audio-recording-why = Gdzie zapisywane są nagrania dźwięku, nagrania z harmonogramu i surowe nagrania I/Q.

settings-audio-takes-over-speakers = { "*" }*Te głośniki to urządzenie serwera dźwięku, a nie karta dźwiękowa.** Użycie ich czyni je też urządzeniem odtwarzania dla *wszystkiego innego* na tym komputerze — inne programy też będą przez nie grać. PipeWire nie pozwala tu jednemu programowi wybrać własnego wyjścia, więc nie da się tego uniknąć. Żeby to zmienić: wybierz kartę dźwiękową albo przywróć domyślne urządzenie komputera (`wpctl set-default <nazwa>`) i wyszukaj ponownie.

settings-audio-takes-over-microphone = { "*" }*Ten mikrofon to urządzenie serwera dźwięku, a nie karta dźwiękowa.** Użycie go czyni go też urządzeniem nagrywania dla *wszystkiego innego* na tym komputerze — inne programy też będą z niego nagrywać. PipeWire nie pozwala jednemu programowi wybrać własnego źródła nagrywania, więc nie da się tego uniknąć. Żeby to zmienić: wybierz kartę dźwiękową albo przywróć domyślne urządzenie komputera (`wpctl set-default <nazwa>`) i wyszukaj ponownie.

settings-audio-currently-chosen = ⚠  Obecnie wybrane: { $device }

classic-controls = STEROWANIE

classic-fold-the-column-away-to-a-rail-on = Zwiń kolumnę do paska po lewej. Odczyt i miernik zostają na pasku, a przycisk przywracający kolumnę jest na pasku bocznym.

classic-click-to-open-or-close-this = Kliknij, żeby otworzyć lub zamknąć tę sekcję. Przeciągnij ją na inną sekcję, żeby ją przesunąć — kolejność jest zapamiętywana.

classic-bring-the-control-column-back = Przywróć kolumnę sterowania.

classic-no-radio = brak radia

classic-rate = Próbkowanie

classic-dial = Częstotliwość

classic-receive = Odbiór

classic-listening-screen = ekran nasłuchu

classic-radio-settings = USTAWIENIA RADIA

classic-the-backend-the-sample-rate-the = Sterownik, częstotliwość próbkowania, antena, konwerter i kalibracja tego radia — Ustawienia → Radio, gdzie zawsze były. Kolumna pokazuje, jak są ustawione, a nie drugą kopię regulacji.

classic-counted-in-steps-not-decibels-what = Liczone w krokach, nie w decybelach: ile wart jest jeden krok, zależy od odbiornika, a w SDRplay także od pasma. W prawo to nadal więcej wzmocnienia.

classic-the-plutosdr-s-own-agc-is-setting = To wzmocnienie ustawia własne AGC PlutoSDR, więc przesuwanie suwaka nic nie daje. Ustaw Ustawienia → Radio → AGC na Ręczne, żeby sterować nim tutaj.

classic-squelch = Blokada szumów

classic-gate-the-audio-below-this-power-in = Wycisza dźwięk poniżej tej mocy w paśmie przepustowym odbioru, w dBFS. W lewo — otwarte. Ustaw powyżej szumu i poniżej sygnału.

classic-this-radio-has-not-reported-what = To radio jeszcze nie zgłosiło, co potrafi — jego połączenie jest zamknięte albo nie odpowiedziało.

classic-open-the-link-in-the-radio-strip = Otwórz połączenie na pasku radia, a regulacje nadawania pojawią się tutaj.

classic-this-device-receives-only-it-has = To urządzenie tylko odbiera: nie ma nadajnika, który ten program mógłby kluczować.

classic-transmit-is-offered-by-a-rig-with = Nadawanie jest dostępne w radiu z torem sterowania albo dźwięku — Ustawienia → Radio.

classic-transmit-is-off-for-this-radio-s = Nadawanie jest wyłączone na ekranie tego radia.

classic-settings-radio-show-transmit = Ustawienia → Radio → „Pokazuj regulacje nadawania” je przywraca.

classic-key = Kluczowanie

classic-controlled-envelope-ssb-how-much = SSB z kontrolowaną obwiednią: ile przetwarzania mowy zastosować. W górę — głośniej i bardziej płasko, kosztem pewnych rozprysków po obu stronach.

classic-holding-the-squelch-open-click-to = Blokada szumów trzymana otwarta. Kliknij, żeby przywrócić poprzednie ustawienie.

classic-click-to-hold-the-squelch-open-to = Kliknij, żeby otworzyć blokadę szumów — sprawdzić, czy coś tam jest — i kliknij ponownie, żeby przywrócić ją dokładnie tak, jak była.

panels-received = Odebrane

panels-text = Tekst

panels-hex = Hex

panels-nothing-received-yet = Jeszcze nic nie odebrano.

panels-payload = Dane

panels-blocks = Bloki

panels-sequence = Sekwencja

panels-marginal = na granicy

panels-marginal-caps = NA GRANICY

settings-general-device-type-name = …albo wpisz nazwę — puste to domyślne systemu

settings-general-signed-in-station = Zalogowana stacja

settings-general-sign-out-hint = Zapomina zalogowanie tego urządzenia. Stacja zapyta ponownie przy następnym połączeniu; to połączenie trwa, dopóki go nie zamkniesz.

settings-general-recordings-remote = Nagrania są zapisywane na komputerze, do którego podłączone jest radio. Tam ustaw folder.

settings-general-folder = Folder

settings-general-choose = WYBIERZ…

settings-general-choose-hint = Wybierz folder, do którego zapisywane są nagrania

settings-general-default = DOMYŚLNY

settings-general-default-hint = Wróć do domyślnego — Twojego folderu muzyki albo katalogu konfiguracji, gdy system go nie ma

settings-general-recordings-dir-note = Gdzie zapisywane są nagrania dźwięku, nagrania z harmonogramu i surowe nagrania I/Q. Domyślnie: podfolder sdroxide w Twoim folderze muzyki albo folder recordings w katalogu konfiguracji, gdy system nie udostępnia folderu muzyki.

settings-general-sign-out = WYLOGUJ

settings-general-fallback-password = Hasło dla { $stations } jest zapamiętane w tej przeglądarce, bo nie odpowiedziała ciasteczkiem logowania. Starsze stacje tak robią; to nie to samo.

settings-general-device-hint-speakers = Dokładna nazwa, pod którą otwierane są Twoje głośniki. Wybierz ją z listy, gdy tam jest; wpisz, gdy lista jej nie pokazuje — serwer dźwięku może oferować urządzenie, którego API systemu nie wylicza. Puste używa domyślnego systemu.

settings-general-device-hint-microphone = Dokładna nazwa, pod którą otwierany jest Twój mikrofon. Wybierz ją z listy, gdy tam jest; wpisz, gdy lista jej nie pokazuje — serwer dźwięku może oferować urządzenie, którego API systemu nie wylicza. Puste używa domyślnego systemu.

settings-general-device-hint-radio-rx = Dokładna nazwa, pod którą otwierany jest dźwięk odbioru tego radia. Wybierz ją z listy, gdy tam jest; wpisz, gdy lista jej nie pokazuje — serwer dźwięku może oferować urządzenie, którego API systemu nie wylicza. Puste używa domyślnego systemu.

settings-general-device-hint-radio-tx = Dokładna nazwa, pod którą otwierany jest dźwięk nadawania tego radia. Wybierz ją z listy, gdy tam jest; wpisz, gdy lista jej nie pokazuje — serwer dźwięku może oferować urządzenie, którego API systemu nie wylicza. Puste używa domyślnego systemu.

settings-general-device-hint-other = Dokładna nazwa, pod którą otwierane jest urządzenie. Wybierz ją z listy, gdy tam jest; wpisz, gdy lista jej nie pokazuje — serwer dźwięku może oferować urządzenie, którego API systemu nie wylicza. Puste używa domyślnego systemu.

settings-general-cb-world = Świat / freeband — 80 kanałów

settings-general-cb-cept = CEPT / UE — 40 kanałów

settings-general-cb-germany = Niemcy — 80 kanałów

settings-general-cb-uk = Wielka Brytania — 27/81, 40 kanałów

settings-general-cb-us = Stany Zjednoczone — 40 kanałów

settings-general-cb-australia = Australia — 40 kanałów

settings-general-cb-pmr446 = PMR446 — 16 kanałów (446 MHz)

settings-general-cb-dpmr446 = dPMR446 — 32 kanały (446 MHz)

playback-radio-n = { " " }· radio { $n }

playback-no-stamp = brak znacznika w nazwie — gra w bieżącym trybie

playback-title = ODTWARZANIE — nagrany dźwięk

playback-find-hint = tryb, MHz, data, nazwa…

playback-refresh-hint = Wczytaj ponownie folder nagrań

playback-asking = Pytam stację o jej nagrania…

playback-folder = Folder: { $dir }

playback-none = Jeszcze brak nagrań. Naciśnij REC → MP3 albo WAV, gdy coś jest w eterze; plik pojawi się tutaj, nazwany czasem, częstotliwością i trybem.

playback-on = ▶ WŁ.

playback-play = ▶ ODTWÓRZ

playback-iq-hint = To nagranie I/Q, nie dźwięk. Odtwarzanie bierze dźwięk zapisany przez nagrywarkę; nagranie I/Q odtwarza się z --file.

playback-not-while-tx = Nie podczas nadawania

playback-play-hint = Odtwórz to nagranie do dekoderów od początku

playback-busy-playing = Trwa odtwarzanie — zatrzymaj je przed usunięciem

playback-busy-recording = Nadal jest nagrywane — zatrzymaj REC przed usunięciem

playback-delete-ask = USUNĄĆ?

playback-delete-hint-armed = Naciśnij ponownie, żeby usunąć ten plik na stałe. Nie da się tego cofnąć.

playback-delete-hint = Usuń to nagranie z folderu (najpierw zapyta jeszcze raz)

playback-strip-label = ▶ ODTWARZANIE

playback-not-live = nie na żywo — radio jest wstrzymane

playback-carry-on = Odtwarzaj dalej

playback-pause = ⏸ PAUZA

playback-pause-hint = Pauza — dekodery słyszą ciszę, dopóki nie wznowisz

playback-again = ↺ JESZCZE RAZ

playback-again-hint = Wróć na początek — kolejna próba obrazka albo dekodu

playback-loop = PĘTLA

playback-loop-hint = Zacznij od początku, gdy plik się skończy

playback-stop = ■ STOP

playback-stop-hint = Zakończ odtwarzanie i przywróć radio tam, gdzie było

playback-files = PLIKI

playback-end-of-file = koniec pliku

playback-paused = pauza

playback-recorded-on-mode = Nagrane na { $mhz } MHz w { $mode } — częstotliwość i tryb ustawiono z nazwy pliku.

playback-recorded-on = Nagrane na { $mhz } MHz — częstotliwość i tryb ustawiono z nazwy pliku.

playback-no-dial-mode = Nazwa nie zawiera częstotliwości ani trybu, więc gra w bieżącym trybie — wybierz dekoder z menu trybów.

playback-format-stereo = { $rate } Hz, stereo — odtwarzany jest lewy kanał (odbiór).

playback-format-mono = { $rate } Hz, mono — odtwarzany jest jedyny kanał.

playback-stopped = Zatrzymano: { $fault }

playback-intro = Odtwórz nagranie do dekoderów — SSTV, CW, RTTY, PSK, FT8 i każdego innego trybu dekodowanego z dźwięku. Radio jest wstrzymane podczas odtwarzania, częstotliwość i tryb ustawiają się na te, na których zrobiono nagranie, a STOP przywraca radio. Zmień tryb podczas odtwarzania, żeby spróbować innego dekodera.

widgets-worked-before-any = Zrobiony wcześniej

controls-action-tune = Strojenie VFO

controls-action-rit-offset = Przesunięcie RIT

controls-action-xit-offset = Przesunięcie XIT

controls-action-volume = Głośność

controls-action-sub-volume = Głośność drugiego RX

controls-action-squelch = Blokada szumów

controls-action-filter-width = Szerokość filtra

controls-action-filter-shift = Przesunięcie filtra

controls-action-agc-max-gain = Maks. wzmocnienie AGC

controls-action-manual-gain = Wzmocnienie ręczne (AGC wył.)

controls-action-tx-drive = Wysterowanie TX

controls-action-tune-drive = Wysterowanie Tune

controls-action-mic-gain = Wzmocnienie mikrofonu

controls-action-digi-audio-freq = Przesunięcie dźwięku trybu cyfrowego

controls-action-spectrum-zoom = Zoom widma

controls-action-spectrum-pan = Przesuwanie widma

controls-action-spectrum-floor = Podłoga widma

controls-action-spectrum-ceiling = Sufit widma

controls-action-ptt = PTT

controls-action-tune-carrier = Nośna TUNE

controls-action-mute = Wyciszenie

controls-action-noise-blanker = Wygaszacz zakłóceń

controls-action-nr-cycle = Redukcja szumów (przełączanie)

controls-action-auto-notch = Auto-notch

controls-action-binaural = Dźwięk binauralny

controls-action-agc-cycle = AGC (przełączanie)

controls-action-sub-rx = Drugi odbiornik

controls-action-split = Split

controls-action-rit-enable = RIT wł./wył.

controls-action-xit-enable = XIT wł./wył.

controls-action-rit-clear = Zeruj RIT

controls-action-xit-clear = Zeruj XIT

controls-action-vfo-toggle = Przełącz VFO A/B

controls-action-swap-vfos = Zamień A↔B

controls-action-copy-a-to-b = Kopiuj A→B

controls-action-band-up = Pasmo w górę

controls-action-band-down = Pasmo w dół

controls-action-mode-next = Następny tryb

controls-action-mode-prev = Poprzedni tryb

controls-action-record-toggle = Nagrywanie wł./wył.

controls-action-abort-tx = Przerwij nadawanie

controls-action-cw-straight = CW klucz ręczny

controls-action-voice-stop = Zatrzymaj nagranie głosowe

controls-action-tone-burst = Impuls 1750 Hz

controls-action-fit-span = Dopasuj zakres

controls-action-zoom-in = Powiększ

controls-action-zoom-out = Pomniejsz

controls-action-peak-hold = Podtrzymanie szczytów

controls-action-spectrum-collapse = Zwiń widmo

controls-action-waterfall-collapse = Zwiń wodospad

controls-action-waterfall-flip = Odwróć wodospad

controls-action-toggle-help = Okno instrukcji

controls-action-toggle-settings = Okno ustawień

controls-action-toggle-logbook = Okno dziennika łączności

controls-action-toggle-spots = Okno spotów

controls-action-toggle-memories = Okno pamięci

controls-action-toggle-voice = Okno nagrań głosowych

controls-action-workspaces = Okno obszarów roboczych

controls-action-speak-status = Odczytaj stan głosem

controls-action-speak-repeat = Powtórz ostatni komunikat

controls-action-speech-silence = Przestań mówić

controls-action-speech-toggle = Zapowiedzi głosowe wł./wył.

controls-action-broadcast-labels = Etykiety radiofonii (strojona / całe pasmo)

controls-action-select-vfo = Wybierz VFO { $vfo }

controls-action-band = Pasmo { $band }

controls-action-mode = Tryb { $mode }

controls-action-recall-memory = Przywołaj pamięć { $n }

controls-action-voice-slot = Nagranie głosowe { $n }

controls-group-tuning = Strojenie

controls-group-receive = Odbiór

controls-group-transmit = Nadawanie

controls-group-display = Wyświetlanie

controls-group-windows = Okna

controls-group-speech = Mowa

controls-midi-note = Nuta

controls-midi-cc = CC

controls-midi-pitch-bend = Pitch bend

controls-midi-program = Program

controls-midi-any = dowolny

controls-midi-msg = { $kind } { $data }  kan. { $ch }

controls-midi-msg-pitch-bend = Pitch bend  kan. { $ch }

panels-float-chip-hint = PŁYWAJĄCY — wyjmij ten panel do pływającego panelu i oddaj miejsce wodospadowi; przycisk dokowania na nim go przywraca

panels-map-style-radar = Radar — ciemne tło, wypełniony ląd. Na tym czyta się obraz ruchu lotniczego

panels-map-style-terrain = Teren — ląd podniesiony i ocieplony, żeby wyglądał jak grunt, granice przyciemnione

panels-map-style-chart = Mapa lotnicza — blady ląd, wyraźne granice i siatka, wygląd mapy lotniczej

panels-heard-me-chip = SŁYSZELI MNIE

panels-heard-me-hint = Zaznacz kółkiem każdą stację, która zgłosiła odbiór tego znaku na bieżącym paśmie, z PSK Reporter, w lokatorze zgłaszającego. Odwrotność spotów PSK: tamte to stacje, które słyszy to radio. Odświeżane co godzinę, za ostatnią godzinę; wymaga włączonego źródła PSK w Ustawienia → Spoty i znaku ustawionego na karcie Ogólne.

panels-period-label = okres

panels-sub-mode-label = podtryb

panels-front-end-overloading = ⚠ PRZESTEROWANIE WEJŚCIA — zmniejsz wzmocnienie RF (LNA/IF) albo przesuń antenę

panels-front-end-overloading-hint = Odbiornik jest wysterowany ponad pełną skalę, więc dźwięk jest głośny, ale nie niesie sygnału — nic się nie zdekoduje, dopóki to trwa. Zmniejsz wzmocnienie RF/LNA (więcej tłumienia), obniż wzmocnienie IF albo włącz AGC. Zwykłą przyczyną jest silny pobliski nadajnik albo inne radio na tym samym paśmie.

panels-enigma-hint = Maszyna Enigma — zaszyfruj wiadomość na wojennym panelu i rozszyfruj szyfrogram odebrany z eteru

panels-slot-bar-heard-hint = Podąża za dźwiękiem w głośnikach: biały, gdy słychać ramkę, zielony, gdy się skończyła, i wraca na początek, gdy zaczyna się następna. Czasy są z trybu, więc krótsza ramka i tak wypełnia pasek.

scanner-broadcast-band = Pasmo radiofonii

scanner-all = WSZYSTKO

scanner-stop-only-on-channels-that-sound = Zatrzymuj się tylko na kanałach, które brzmią jak rozmowa: głos jest okresowy, wypełnia pasmo mowy i narasta oraz opada kilka razy na sekundę, czego nie robi nośna, gwizd ani pakiet danych. Każdego kandydata słucha się co najmniej pół sekundy, bo tyle trzeba, żeby usłyszeć sylabę.

scanner-nothing-in-this-scan-is-in-a-mode = Nic w tym skanie nie jest w trybie przenoszącym mowę — szukanie głosu tutaj działałoby i nigdzie by się nie zatrzymało, więc nie jest dostępne, dopóki takiego nie ma. Głos niosą FM, AM i wstęgi boczne; tryby cyfrowe nie.

scanner-voice = GŁOS

scanner-stop-only-where-somebody-is = zatrzymuj się tylko tam, gdzie ktoś mówi

scanner-no-voice-to-look-for-in-these = w tych trybach nie ma głosu do szukania

scanner-sql = SQL

scanner-how-long-to-stay-on-a-candidate = Jak długo zostać na kandydacie przed oceną. Sprawdzanie głosu potrzebuje co najmniej tyle: głos to rytm sylab, a pół sekundy to dwie z nich

scanner-listening-for-a-voice = nasłuchuję głosu…

scanner-scan-band-hover = Skanuj { $name } ({ $lo }-{ $hi } kHz)

scanner-range-to = do

scanner-mode-no-speech = { $mode } nie przenosi mowy — te kanały są pomijane

scanner-voice-holding = głos { $score } · ktoś mówi

scanner-voice-passed = pominięto { $mhz } MHz · głos { $score }

frame-no-contrast-fit = Brak kontrastu — kliknij FIT

frame-levels-hidden-hint = Podłoga/sufit wyświetlania są poza wszystkim na ekranie, więc wodospad ma jeden płaski kolor. Kliknij, żeby dopasować je do tego, co słyszy radio.

frame-bw-waterfall = BW waterfall · { $span }

frame-bw-waterfall-unknown = BW waterfall · —

frame-every-module-own-window = każdy moduł jest we własnym oknie

frame-window-chip-hint = OKNO — przenieś to okno do osobnego okna systemu, żeby postawić je na innym monitorze

frame-dock-panel-pane-hint = ZADOKUJ — przywróć ten panel do obszaru pod wodospadem

frame-dock-panel-hint = ZADOKUJ — włóż ten panel z powrotem pod wodospad

frame-dock-spectrum-hint = ZADOKUJ — przywróć to widmo do głównego okna, tak samo jak zamknięcie tego okna, bez szukania jego krzyżyka.

frame-dock-band-menu-hint = ZADOKUJ — przywróć wybór pasma i trybu do głównego okna, tak samo jak zamknięcie tego okna, bez szukania jego krzyżyka.

frame-dock-rotator-hint = ZADOKUJ — przywróć rotor do głównego okna, tak samo jak zamknięcie tego okna, bez szukania jego krzyżyka.

frame-module-panadapter = panadapter

frame-module-panel = panel

frame-module-controls = sterowanie

frame-module-aux-panadapter = dodatkowy panadapter

frame-module-band-mode = pasmo i tryb

frame-module-rotator = rotor anteny

frame-detached-title = { $flavor } — { $name }

frame-workspace-missing = Brak zapisanego obszaru roboczego { $n } — zapisz go w Ustawienia › UI › Obszary robocze, a ten klawisz go przywoła.

frame-no-operating-panel = Brak panelu obsługi w { $mode } — jest odłączony, a ten tryb go nie ma.

frame-rx-only-nudge = To radio tylko odbiera — nie ma nadajnika. Ukryć regulacje nadawania i użyć ekranu nasłuchu?

frame-listening-controls = Regulacje nasłuchu

frame-listening-controls-hint = Ukryj regulacje nadawania i przełącz to radio na ekran nasłuchu (Ustawienia → Radio). Nic nie jest przestrajane, a dekoder dalej działa.

frame-update-available = Dostępne jest SDR Oxide Brown { $tag } — masz { $version }.

frame-download = Pobierz

frame-download-hint = Otwiera stronę wydania w przeglądarce

frame-tuning-catching-up = strojenie — radio nadrabia

frame-roll-up-hint = Zwiń — zostaw pasek tytułu i oddaj okno wodospadowi

frame-unroll-hint = Rozwiń — pokaż panel ponownie

frame-window-panel-hint = OKNO — daj temu panelowi własne okno, żeby postawić je na innym monitorze

frame-panel-window-title = { $mode } — panel

frame-auto-stopped-stop-control = auto zatrzymane: użyto przycisku zatrzymania

frame-dont-show-again = Nie pokazuj więcej

frame-dont-show-again-hint = Zapamiętaj to potwierdzenie na tym ekranie. Blokada nadal jest wyłączona, dopóki silnik działa z --oob-tx — to tylko przestaje pokazywać ostrzeżenie.

frame-cb-window-title = ⚠  11 m (CB) — TO NIE JEST PASMO AMATORSKIE

frame-cb-about-to-allow = Zamierzasz zezwolić na nadawanie w paśmie 11 m.

frame-cb-not-amateur = 11 m nie jest pasmem amatorskim. To osobna służba radiowa z własnymi kanałami, trybami, limitami mocy i homologowanym sprzętem, a to wszystko różni się w poszczególnych krajach. Nadawanie tam podlega przepisom kraju, z którego pracujesz.

frame-cb-only-continue = Kontynuuj tylko wtedy, gdy wiesz, na co Twój kraj pozwala na 27 MHz i mieścisz się w tym — za nadawanie odpowiadasz Ty.

frame-cancel = Anuluj

frame-saved-to-profile = zapisano w profilu { $name }

frame-saved-as-default = zapisano jako domyślne tej stacji (serwer nie ma hasła, więc to dostaje każdy klient)

frame-bindings-offer-title = Ten profil ma przypisania klawiszy

frame-bindings-offer-profile = Profil, na który się zalogowałeś ({ $name }), przechowuje na serwerze przypisania klawiatury i myszy, a ta przeglądarka ich nie używa. To bezpieczne ustawienie domyślne — na stacji współdzielonej z innymi klawiatura też jest wspólna, a przejęcie przez jedno logowanie cudzego PTT albo spacji to realne zagrożenie.

frame-bindings-offer-default = Domyślny profil tej stacji przechowuje na serwerze przypisania klawiatury i myszy, a ta przeglądarka ich nie używa. To bezpieczne ustawienie domyślne — na stacji współdzielonej z innymi klawiatura też jest wspólna, a przejęcie przez jedno logowanie cudzego PTT albo spacji to realne zagrożenie.

frame-bindings-offer-choice = Użyj ich tutaj albo je zostaw. Tak czy inaczej dostaniesz informację, które obowiązują, i nic się nie zmieni bez Twojego wyboru.

frame-bindings-use = Użyj przypisań tego profilu

frame-bindings-keep-mine = Zostaw moje (i nie pytaj więcej)

frame-bindings-using-profile = używam przypisań klawiszy zapisanych dla tego profilu

frame-bindings-keeping-own = zostają własne przypisania klawiszy tego urządzenia; więcej nie pytam

frame-look-back-to-profile = przywrócono wygląd zapisany dla tego profilu

frame-look-none-stored = ten profil nie ma jeszcze zapisanego wyglądu — najpierw go zapisz

frame-antenna-rotator-caption = ROTOR ANTENY

bands-condx-global-forecast-rest-what = WARUNKI to globalna prognoza. WSPR to to, co słyszała światowa sieć WSPR (wspr.live); TRASY, ZASIĘG i NAJLEPSZE to to, co słyszała ta stacja i RBN. Pusty wiersz oznacza, że nic nie zdekodowano — co może znaczyć, że pasmo było zamknięte, albo tylko, że nikogo na nim nie było.

bands-km-s-parent-peak-rate =
    { $name } ({ $code }) — { $velocity_kms } km/s, ciało macierzyste { $parent }. Szczytowa aktywność ZHR { $zhr } około { $peak }.
    
    Radiant nad horyzontem oznacza, że ślady mogą do Ciebie dotrzeć; szybki rój zostawia dłużej żyjące zjonizowane ślady do łączności meteorowych na 6 m i 2 m oraz krótkie otwarcia na 10 m/11 m.

bands-hearing-means-path-open-each = { $callsign } w { $location } — jeśli go słychać, trasa na { $band } jest otwarta. 10 m (28.200 MHz) to najbliższe pasmo amatorskie, które pokazuje warunki na 11 m. Każdy beacon co 10 s przechodzi pasmo wyżej, więc ten wiersz zmienia się w każdym okresie.

bands-wspr-activity-old = · aktywność WSPR, wiek { $age } (wspr.live)

bands-psk-activity-old = · aktywność PSK, wiek { $age }

bands-activity-hover =
    Globalna aktywność na { $band } w ostatnich 15 minutach, według { $source }:
    { $paths } raportów odbioru · { $tx } nadajników · { $rx } odbiorników
    
    { $note }
    
    Im bardziej ruchliwe pasmo, tym jaśniej pokazane; to mówi, że pasmo jest gdzieś słyszane, a nie że jest otwarte dla Ciebie.

bands-derived-hover =
    { $band } nie jest jednym z pasm ocenianych przez HAMQSL.com; to opublikowana ocena grupy { $group }, przyjęta jako najbliższy zamiennik.
    
    To prognoza, a nie pomiar Twojej własnej trasy.

bands-wspr-note = Światowa sieć WSPR — beacony słabych sygnałów.

bands-psk-note = Raporty odbioru z trybów aktywności: FT8, FT4 oraz raporty CW/RTTY, których nie obejmują beacony WSPR.

multi-module-windows = OKNA MODUŁÓW

multi-in-its-own-window = WE WŁASNYM OKNIE

multi-docked = ZADOKOWANY

multi-dock-all-windows = ZADOKUJ WSZYSTKIE OKNA

multi-bring-every-module-window-back = Przywróć wszystkie okna modułów do głównego okna

multi-undock-all-windows = ODŁĄCZ WSZYSTKIE OKNA

multi-put-every-module-in-a-window-of = Umieść każdy moduł we własnym oknie — główne okno zostaje z widmem i dekoderami

multi-two-radios-side-by-side-need-a = Dwa radia obok siebie wymagają szerszego okna — ten ekran pokazuje jedno naraz

multi-the-station-s-windows-some-modules = Okna stacji — niektóre moduły są w osobnych oknach systemu. Otwórz, żeby to zmienić.

multi-put-a-module-in-its-own-window-sp1 = Umieść moduł we własnym oknie — SP1 albo AUX SP na innym monitorze, sterowanie RX obok nich. Te same wiersze są w Ustawienia → UI → Odłączone.

multi-module-sp1 = SP1 — widmo

multi-module-sp2 = SP2 (AUX) — drugie widmo

multi-module-panel = Panel obsługi

multi-module-controls = Sterowanie RX

multi-module-band-mode = Pasmo i tryb

multi-module-rotor = Rotor anteny

multi-bring-back = Przywróć { $name } do głównego okna

multi-put-own-window = Umieść { $name } we własnym oknie systemu — z własnym identyfikatorem aplikacji, więc reguła okien może przypiąć je do monitora

multi-windows-chip = OKNA

sat-off-only-satellites-with = Wyłączone: tylko satelity z zapisanymi częstotliwościami — te, przez które można pracować — i te, które sam wkleiłeś. Włączone: każdy satelita śledzony przez stację, w większości takie, których nikt nie słyszy.

settings-ui-broadcast-stations-hint =
    Które stacje radiofonii może pokazywać okno SŁUCHAJ i etykieta na wodospadzie.
    
    { "**" }W tym zakresie** to to, co robił każdy ekran, zanim był wybór: pół szerokości po obu stronach częstotliwości, czyli to, co powinna obejmować etykieta na tym wodospadzie. **Całe pasmo** pokazuje wszystko z rozkładu, co ma przypisaną pozycję, czyli to, czego szuka słuchacz przeglądający pasmo — kosztem gęstszej mapy.

settings-ui-waterfall-labels = Etykiety wodospadu

settings-ui-tuned-only = Tylko strojona

settings-ui-tuned-only-hint = Nazwij stację, na którą jesteś wystrojony, i nic więcej — jedna nazwa, dla tego, czego słuchasz, zamiast ściany nazw nad pasmem przepustowym.

settings-ui-whole-band = Całe pasmo

settings-ui-whole-band-hint = Nazwij każdego nadawcę, którego rozkład ma teraz w eterze, gdziekolwiek jest. To, czego chcesz przy przeglądaniu pasma, a nie słuchaniu jednej stacji, i przez to gęściej. Także w oknie SPOTY, jako BC ALL.

settings-ui-classic-ui = Klasyczny interfejs

settings-ui-classic-ui-hint =
    Umieść wszystkie regulacje w jednej kolumnie po lewej ze zwijanymi grupami, tak jak układają je SDR++ i SDR++Brown, a resztę oddaj obrazowi. Te same regulacje, te same ustawienia, ułożone tak, jak większość nasłuchowców krótkofalowych już ma pod ręką.
    
    Wymaga okna na tyle szerokiego, żeby wodospad zachował swoją część: poniżej tego kolumna jest pomijana, a pasek rysowany jak zwykle, a panel poszerza się lub zwęża, przeciągając jego prawą krawędź. Wyłączone: własny pasek tego programu działa dokładnie jak dotąd.

settings-ui-classic-ui-check = regulacje w kolumnie po lewej

settings-ui-updates = Aktualizacje

settings-ui-updates-check = sprawdzaj nowe wydanie przy uruchomieniu

settings-ui-updates-hint = Raz przy uruchomieniu pyta GitHub Releases tego forka o najnowsze wydanie i pokazuje baner, jeśli jest nowsze niż ta wersja. Liczą się tylko pełne wydania — nightly to wersja wstępna — a wyłączone oznacza brak jakiegokolwiek połączenia na zewnątrz.

settings-ui-undocked = Odłączony — własne okno

settings-ui-docked = Zadokowany w tym oknie

settings-ui-dock-all-hint = Przywróć wszystkie odłączone okna do tego.

settings-ui-undock-all-hint = Umieść każdy moduł we własnym oknie — główne okno zostaje z widmem i dekoderami. Moduł, który nie ma nic do pokazania, jak panel obsługi w trybie fonicznym, nie otwiera okna.

settings-ui-spectrum-line = Linia widma

settings-ui-spectrum-line-hint = Kolor pod linią widma i sposób cieniowania: Stały to jeden kolor w całości, Gradient jest pełny na dole i zanika ku górze, Mieszany jest pełny w dolnej połowie i zanika w górnej. Sama linia zostaje cyjanowa. Przycisk FILL w menu SPEC włącza wypełnienie, a jego wiersz linii wybiera cieniowanie.

settings-ui-fill = Wypełnienie

settings-ui-fill-colour = kolor

settings-ui-simple-ui = Prosty interfejs

settings-ui-simple-ui-hint =
    Ukrywa zaawansowane dodatki z górnego paska: widok 3D, skimmery, przełączniki warstw widma/wodospadu, dyplomy, satelity, dekodowanie ISM i pocztę radiową. Wszystko, po co sięga operator CB albo nasłuchowiec — strojenie, tryb, głośność, blokada szumów, szerokość pasma, wodospad, pamięci, skanowanie — zostaje.
    
    Nic nie jest wyłączane, tylko ukrywane: wyłącz to z powrotem, żeby przyciski wróciły.

settings-ui-simple-ui-check = ukryj zaawansowane przyciski

settings-ui-wake-lock = Blokada wygaszania

settings-ui-wake-lock-hint =
    Utrzymuje ekran włączony, gdy ta strona jest na wierzchu, żeby telefon lub tablet zostawiony na wodospadzie nie przyciemniał się i nie blokował po minucie bez dotyku. Odbiór, dźwięk i dekodowanie tego nie potrzebują — działają tak czy inaczej — chodzi o to, żeby ekran był czytelny.
    
    Pasuje do kłódki na paskach telefonu i tabletu: zablokuj ekran przed przypadkowymi palcami i trzymaj go zapalonym.
    
    Przeglądarka zabiera blokadę, gdy strona jest ukryta — inna karta albo przycisk zasilania telefonu — a prośba jest ponawiana, gdy tylko strona wróci. Wymaga przeglądarki, która to ma, i bezpiecznej strony (https albo localhost); wiersz obok pola mówi, gdy jest niedostępna albo odmówiono. Zużywa baterię, więc jest wyłączona, dopóki o nią nie poprosisz. Zainstalowany program na komputerze stosuje zamiast tego systemowe ustawienia zasilania.

settings-ui-wake-lock-check = trzymaj ekran włączony

settings-ui-sound-welcome = Powitanie dźwięku

settings-ui-sound-welcome-hint =
    Gdy strona internetowa się otwiera — nowa sesja albo przeładowanie F5 — przeglądarka nie gra dźwięku, dopóki nie dotkniesz strony. To reguła przeglądarki, a bez słowa na ekranie świeża sesja wygląda, jakby nie działała.
    
    Gdy to jest włączone, komunikat na środku ekranu to mówi: 🔇 Stuknij, kliknij albo naciśnij klawisz gdziekolwiek, żeby włączyć dźwięk. Pierwsze kliknięcie, stuknięcie albo klawisz — gdziekolwiek, myszą, touchpadem, palcem albo klawiaturą — zamyka go i włącza dźwięk, i nic więcej nie robi: nie stroi, nie naciska przycisku ani nie uruchamia skrótu. Pokazywany jest tylko przy otwarciu strony, nigdy więcej w trakcie sesji, cokolwiek potem stanie się z dźwiękiem.
    
    Wyłącz, gdy już wiesz, co zrobić: dźwięk nadal czeka na pierwszy dotyk, a ten dotyk działa wtedy normalnie. Zapisywane z Twoim profilem na serwerze. Domyślnie włączone.

settings-ui-sound-welcome-check = komunikat powitalny dźwięku

settings-ui-sound-welcome-browser-only = tylko przeglądarka — zainstalowany program gra dźwięk bez dotyku

settings-ui-profile-screen = Ekran podąża za Twoim profilem

settings-ui-profile-screen-hint =
    Gdy jesteś zdalnym klientem `sdroxide --server`, *wygląd* tego ekranu — motyw, układ, wodospad i widmo, czcionki, Prosty interfejs, warstwy mapy, własny widok panadaptera — jest zapisywany z profilem, na który się zalogowałeś, więc wraca na każdym komputerze, zamiast zaczynać od domyślnych.
    
    { "**" }Zapisywane na serwerze, na bieżąco, gdy jesteś zalogowany** — nie trzeba nic naciskać. To celowe: na pamięci przeglądarki nie można polegać, bo `persist()` działa inaczej w każdej przeglądarce, a sesji tam zapisanej nie może zresetować nikt, kto nie siedzi przy tym urządzeniu. Profil na serwerze to plik, który operator stacji może przywrócić.
    
    Na serwerze **bez hasła** każdy klient to ten sam profil, więc nic nie jest zapisywane, dopóki nie naciśniesz przycisku poniżej — motyw jednego operatora nie może stać się motywem następnego. Nic, co należy do komputera, nigdy nie jest zapisywane, a lokalne radio nie jest dotknięte.

settings-ui-save-to-profile = Zapisz w profilu

settings-ui-back-to-profile = Wróć do profilu

settings-ui-carry-bindings = Przenoś przypisania sterowania

settings-ui-carry-bindings-hint =
    Zapisuje też Twoje przypisania klawiatury i myszy z profilem na serwerze, żeby podążały za logowaniem między przeglądarkami i urządzeniami — ta sama idea co ekran powyżej, dla klawiszy.
    
    { "**" }NIEZALECANE, domyślnie wyłączone.** Na stacji współdzielonej przez kilka osób klawiatura też jest wspólna: profil przenoszący przypisania może zmienić innemu operatorowi PTT, spację albo klawisze strojenia w chwili zalogowania, a włączenie tego może mieć inne, teraz nieoczywiste skutki. Włącz tylko wtedy, gdy serwer jest wyłącznie Twój i łączysz się z nim z kilku własnych urządzeń.
    
    Tylko w forku: to nie jest funkcja oryginału. Ustawienia ekranu powyżej zawsze są przenoszone; to jedyna opcja do włączenia tutaj.

settings-ui-carry-bindings-on = włączone — NIEZALECANE

settings-ui-carry-bindings-off = przenoś je (niezalecane)

settings-ui-carry-bindings-title = Przenosić przypisania sterowania na serwerze?

settings-ui-carry-bindings-body =
    To zapisuje Twoje przypisania klawiatury i myszy z Twoim profilem na serwerze, żeby podążały za Twoim logowaniem między przeglądarkami i urządzeniami.
    
    Na stacji używanej przez inne osoby klawiatura jest wspólna. Profil przenoszący przypisania może zmienić innemu operatorowi PTT, spację albo klawisze strojenia po prostu przez zalogowanie — a włączenie tego może mieć inne, teraz nieoczywiste skutki.
    
    Dlatego nie jest zalecane. Włącz tylko wtedy, gdy serwer jest wyłącznie Twój.

settings-ui-carry-bindings-confirm = Rozumiem — przenoś je mimo to

settings-ui-start-swl = Uruchamiaj w trybie SWL

settings-ui-start-swl-hint =
    Otwiera każdą sesję od razu w trybie SWL, żeby program startował z ekranem nasłuchowca — dla każdego radia, bo to preferencja ekranu, a nie radia.
    
    Przełącznik dla pojedynczego radia jest w Ustawienia → Radio → Regulacje nadawania, więc stacja z jednym radiem nasłuchowym i jednym transceiverem ustawia tam to nasłuchowe, a to zostawia wyłączone. Użycie tamtego przełącznika wyłącza to ustawienie na czas sesji. `--swl` zawsze wygrywa.

settings-ui-start-swl-check = uruchamiaj z włączonym trybem SWL

settings-ui-listen-hides-tx = Karta SŁUCHAJ ukrywa nadawanie

settings-ui-listen-hides-tx-hint =
    Wybranie **SŁUCHAJ** w menu pasma/trybu ukrywa każdą regulację nadawania na tej karcie, a wybranie **OPERATE** przywraca to, co mówi własne ustawienie tego radia.
    
    To nie włączy nadajnika. Radio skonfigurowane tylko do odbioru zostaje tylko do odbioru, a blokada pasm i ostrzeżenie o nadawaniu poza pasmem zostają bez zmian.
    
    Menu pasm pamięta, na której karcie zostało, więc stacja zostawiona w nasłuchu wraca w nasłuchu — regulacje nadawania są ukryte także przy następnym uruchomieniu, a wybranie OPERATE je przywraca. Domyślnie wyłączone, bo zmienia znaczenie karty; pyta raz.

settings-ui-listen-hides-tx-check = ukryj TX na karcie SŁUCHAJ

settings-ui-listen-hides-tx-title = Karta SŁUCHAJ będzie ukrywać regulacje nadawania

settings-ui-listen-hides-tx-body =
    Na karcie SŁUCHAJ regulacje nadawania znikają; na OPERATE wracają dokładnie tak, jak zostawiło je własne ustawienie tego radia.
    
    To niczego nie włącza. To widok tej samej stacji, więc blokada pasm, ostrzeżenie o nadawaniu poza pasmem i ograniczenia nadawania zostają bez zmian.
    
    Karta jest pamiętana: stacja zostawiona na SŁUCHAJ startuje na SŁUCHAJ, z ukrytymi regulacjami nadawania, aż do wybrania OPERATE.
    
    Warto wiedzieć: stacja zostawiona na SŁUCHAJ nadal odbiera na tym, na co karta jest wystrojona, a ukryta regulacja to nie wyłączona regulacja — nadawanie jest wyłączone, bo tak mówią ustawienia, a nie dlatego, że przycisku nie widać.

settings-ui-listen-hides-tx-confirm = Rozumiem — ukryj je na SŁUCHAJ

settings-ui-swl-mode = Tryb SWL

settings-ui-swl-mode-hint =
    Ukrywa każdą regulację nadawania tego radia — PTT, WOŁAJ CQ, poziom TX, WYŚLIJ, BEACON, wszystko — i zamienia krótkofalarskie dodatki paska (spoty, dyplomy) na nasłuchowe (ROZKŁAD i DZIENNIK SWL, dziennik odbiorów). Ten sam przełącznik co Ustawienia → Radio → Regulacje nadawania, osobno dla każdego radia: dongle nasłuchowy może być w tym trybie, a transceiver obok zachowuje nadajnik.
    
    Sprzęt nadal może nadawać; to tylko ukrywa regulacje. `--swl` wymusza to dla każdego radia na czas uruchomienia.
    
    Działa po Zastosuj.

settings-ui-swl-mode-check = ukryj wszystkie regulacje nadawania

settings-ui-report-picture = Obrazek raportu

settings-ui-report-picture-hint =
    Obrazek dołączany do raportu odbioru, gdy wysyłasz go mailem do nadawcy — Twoja karta, zdjęcie, cokolwiek chcesz pokazać stacji. Jeden obrazek dla stacji, używany w każdym raporcie.
    
    Zostaw nieustawiony, a raport pójdzie zwykłym tekstem, co jest całkiem dobrym raportem.

settings-ui-report-picture-none = brak — raport idzie jako tekst

settings-ui-choose = Wybierz…

settings-ui-report-picture-pick = Wybierz obrazek na tym komputerze

settings-ui-report-note = Notatka raportu

settings-ui-report-note-hint = Twoja stała notatka, wpisywana z góry w każdy raport odbioru — kim jesteś, na czym słuchasz, cokolwiek, o co stacja pyta raz, a nie w każdym liście. Zwykły tekst w zwykłym pliku: nie jest tajny.

settings-ui-report-note-hint-text = opcjonalnie — np. „Szczegóły na życzenie”

sstv-keep-dial = ZOSTAW CZĘST.

sstv-keep-dial-on-hint = Włączone: wybranie SSTV zostawia częstotliwość tam, gdzie się wystroiłeś, więc dekoder działa na każdej częstotliwości. Opublikowane częstotliwości SSTV nadal są w wyborze ⇵. Kliknij, żeby wrócić do przechodzenia na częstotliwość SSTV pasma.

sstv-keep-dial-off-hint = Wyłączone: wybranie SSTV przenosi częstotliwość na częstotliwość SSTV pasma, gdy jesteś dalej niż 3 kHz od niej. Kliknij, żeby zamiast tego zostawiać częstotliwość, na którą się wystroiłeś, i dekodować SSTV na każdej częstotliwości. Strojenie po wybraniu SSTV nigdy nie jest cofane, w obu przypadkach.

sstv-clear-rx = Wyczyść Rx

sstv-clear-rx-hint = Wyrzuć obrazek — skończony i w połowie narysowany — i nasłuchuj następnego nagłówka.

sstv-audio-present-no-header = jest dźwięk · jeszcze brak nagłówka SSTV

sstv-editor = Edytor…

sstv-editor-hint = Skomponuj sam obrazek: przesuwany tekst, dowolna czcionka, pasek w poprzek albo w dół ramki

sstv-save-image-as = Zapisz obrazek jako…

sstv-save-copy-asks-file = Zapisz kopię na tym komputerze — zapyta o plik

sstv-picture-still-loading = Obrazek wciąż się wczytuje

sstv-share-hint-direct = Wyślij ten obrazek komuś — WhatsApp, Telegram albo cokolwiek innego na tym urządzeniu

sstv-share-hint-save = Zapisz ten obrazek i otwórz wiadomość, żeby go wysłać

sstv-share-picture = Udostępnij obrazek…

sstv-reupload-hint = Wyślij ten obrazek z powrotem w eter — wczytuje go do miejsca nadawania { $slot }

sstv-radio-cannot-transmit = To radio nie może nadawać

sstv-reupload = Nadaj ponownie

sstv-unidentified = niezidentyfikowany

sstv-send-picture = Wyślij ten obrazek

sstv-qsl-to = Do

sstv-the-card = Karta

sstv-the-card-hint = To trafia na drukowaną kartę obok obrazka. Zostaw którekolwiek puste, a po prostu nie zostanie narysowane — karta nigdy nie podaje raportu, którego nikt nie dał.

sstv-date-utc = Data (UTC)

sstv-rst-sent = RST nadany

sstv-rst-received = RST odebrany

sstv-qsl-note = Uwaga

sstv-add-address = Dodaj adres, żeby to wysłać.

sstv-saves-opens-mail-hint = Zapisuje obrazek i otwiera program pocztowy — dołączenie go to tam jedno kliknięcie.

sstv-browser-cannot-attach-hint = Karta przeglądarki nie może dołączyć pliku do wiadomości, więc to zapisuje obrazek i otwiera wiadomość; dołącz załącznik ręcznie.

sstv-save-open-mail = Zapisz obrazek i otwórz pocztę

sstv-mail-not-opened = Obrazek zapisany, a wiadomość skopiowana — wklej ją do programu pocztowego. Nie udało się otworzyć programu pocztowego.

sstv-qsl-saved-where-chosen = { $name } (zapisany tam, gdzie wybrałeś)

sstv-qsl-downloaded = { $name } — pobrany do folderu pobranych tej przeglądarki

sstv-picture-editor = Edytor obrazka

sstv-slot-n = Miejsce { $n }

sstv-slot-layers-hint = Własne warstwy tego miejsca nadawania

sstv-station-overlay = Nakładka stacji

sstv-station-overlay-hint = Jeden zestaw warstw, który każde miejsce rysuje pod swoimi — znak, w wybranym rogu. Ustawiany raz, składany z tekstem każdego miejsca, a nie zamiast niego.

sstv-draw-under-slot = rysuj pod tym miejscem

sstv-draw-under-slot-hint = Rysuj nakładkę stacji pod warstwami tego miejsca. Wyłącz dla obrazka, który już ma identyfikację — zwykle retransmitowanej mozaiki — żeby nie była stemplowana dwa razy.

sstv-overlay-note = Nakładka stacji: każde miejsce rysuje te warstwy pod swoimi. Przeciągnij linię na obrazku, żeby ją przesunąć.

sstv-slot-text-note = Własny tekst tego miejsca, rysowany tam, gdzie go postawisz. Przeciągnij linię na obrazku, żeby ją przesunąć; pasek linii przesuwa się razem z nią.

sstv-no-picture-in-slot = Brak obrazka w tym miejscu — wczytaj go poniżej

sstv-base = Podkład

sstv-base-hint = Na obrazku którego miejsca rysowane są te warstwy

sstv-compose-over-hint = Komponuj na obrazku tego miejsca

sstv-slot-empty = To miejsce jest puste

sstv-picture-btn = Obrazek…

sstv-load-picture-hint = Wczytaj obrazek do tego miejsca

sstv-use-received = Użyj odebranego

sstv-use-received-hint = Podłóż pod te warstwy obrazek, który właśnie przyszedł, żeby odpowiedź niosła jego obrazek i Twój znak

sstv-received-now-base = odebrany obrazek jest teraz podkładem

sstv-add-text = ＋ Tekst

sstv-add-strip = ＋ Pasek

sstv-n-lines =
    { $n } { $n ->
            [one] linia
            [few] linie
            [many] linii
           *[other] linii
        }

sstv-draw-this-line = Rysuj tę linię

sstv-strip-paren = (pasek)

sstv-draw-later-hint = Rysuj tę linię później niż te powyżej

sstv-draw-earlier-hint = Rysuj tę linię wcześniej

sstv-copy = Kopiuj

sstv-face = Czcionka

sstv-colour = Kolor

sstv-line-text-hint = co mówi linia

sstv-the-letters = Litery

sstv-composer-outline = obrys

sstv-the-edge = Krawędź wokół nich

sstv-placement = Położenie

sstv-down-frame = w dół ramki

sstv-down-frame-hint = Obróć linię o ćwierć obrotu, żeby czytała się w dół — znak wzdłuż boku obrazka

sstv-strip = Pasek

sstv-behind = pod spodem

sstv-behind-hint = Pasek koloru pod linią, w poprzek obrazka albo w dół, wyśrodkowany na linii

sstv-strip-first-edge = Pasek, przy pierwszej krawędzi

sstv-thickness = Grubość

touchlock-locked-hover = Ekran zablokowany przed przypadkowym dotykiem. Przytrzymaj tutaj 3 sekundy, żeby odblokować.

touchlock-unlocked-hover = Zablokuj ekran przed przypadkowym dotykiem: częstotliwość, pasmo, tryb, filtry i wodospad przestają reagować na palec. Odbiór i dźwięk działają dalej. Przytrzymaj 3 sekundy, żeby odblokować. Po odblokowaniu kłódka odpoczywa 10 sekund, zanim stuknięcie znów ją zablokuje, więc palec, który odblokował, nie zablokuje jej od razu z powrotem.

touchlock-hold = TRZYMAJ { $s } s…

touchlock-unlocked = ODBLOKOWANY

touchlock-locked-hold = ZABLOKOWANY · przytrzymaj 3 s

touchlock-unlocked-relock = ODBLOKOWANY · blokada za { $s } s

chrome-hide-message-hover = Ukryj ten komunikat na zawsze. Nic w Twoich ustawieniach się nie zmienia, a porada jest w instrukcji.

chrome-close-message-hover = Zamknij ten komunikat. Nic więcej się nie zmienia.

settings-ui-window-label = Okno { $module }

settings-ui-undock-hint =
    Po odłączeniu ten moduł przechodzi do własnego okna, a główne okno oddaje miejsce temu, co zostało — postaw wodospad na drugim monitorze albo sterowanie na trzecim. Zamknięcie jego okna dokuje go z powrotem.
    
    Na Waylandzie rozmiar wraca, ale o położeniu okna decyduje kompozytor: ustaw je jako pływające i przypnij do monitora regułą okien pasującą do app-id "{ $app_id }".

settings-ui-workspace-restore-out = Przywróć ten układ — { $n } moduł(y) we własnych oknach

settings-ui-profile-in-use-named = w użyciu: profil { $name }

settings-ui-profile-in-use-default = w użyciu: domyślny tej stacji

settings-ui-profile-not-in-use = jeszcze nieużywany — nic nie zapisano dla tego logowania

settings-ui-module-panadapter = Panadapter

settings-ui-module-controls = Sterowanie

settings-ui-module-aux = AUX SP (drugie widmo)

settings-ui-module-band-menu = Wybór pasma i trybu

settings-ui-broadcast-scope-in-view = W tym zakresie

settings-ui-fill-fixed = Stały

settings-ui-fill-gradient = Gradient

settings-ui-fill-mixed = Mieszany

settings-ui-spot-kind-heard-me = SŁYSZELI MNIE

settings-ui-wake-held = ekran trzymany włączony

settings-ui-wake-asking = pytam przeglądarkę…

settings-ui-wake-unsupported = niedostępne tutaj — wymaga przeglądarki, która to ma, i strony https

settings-ui-wake-refused = przeglądarka odmówiła (oszczędzanie energii?)

settings-ui-wake-native = tylko przeglądarka — zainstalowany program stosuje systemowe ustawienia zasilania

settings-ui-workspaces = Obszary robocze

settings-ui-workspaces-note = Nazwany układ okien — które moduły są we własnych oknach i gdzie te okna są. Zapisz obecny albo przywróć zapisany. Do dziesięciu.

settings-ui-workspaces-none = Jeszcze nie zapisano obszarów roboczych.

settings-ui-workspace-restore-home = Przywróć ten układ — każdy moduł w głównym oknie

settings-ui-workspace-forget = Zapomnij ten obszar roboczy

settings-ui-workspace-name = nazwij ten układ

settings-ui-workspace-save = ZAPISZ BIEŻĄCY

settings-ui-workspace-full = Dziesięć obszarów roboczych to limit, jaki trzyma SDRuno; najpierw usuń jeden

settings-ui-workspace-save-hint = Zapisz obecny układ pod tą nazwą

settings-ui-workspace-name-first = Najpierw wpisz nazwę

sstv-composer-fade = przejście

sstv-layouts = UKŁADY

sstv-name-layout-hint = nazwij ten układ

sstv-keep-layout-hint = Zachowaj ten układ pod tą nazwą

sstv-layout-renamed = zmieniono nazwę na "{ $name }"

sstv-layout-saved-as = zapisano jako "{ $name }"

sstv-rename-cancelled = zmiana nazwy anulowana

sstv-no-layouts-yet = Jeszcze brak zapisanych układów — nazwij jeden powyżej.

sstv-load-layout-hint = Wczytaj ten układ do edytowanego obrazka

sstv-layout-loaded = wczytano "{ $name }"

sstv-rename-layout-hint = Zmień nazwę "{ $name }"

sstv-layout-renaming = zmiana nazwy "{ $name }"

sstv-duplicate-layout-hint = Powiel "{ $name }"

sstv-layout-copy-name = { $name } kopia

sstv-layout-duplicated = powielono jako "{ $name }"

sstv-forget-layout-hint = Zapomnij układ "{ $name }"

sstv-layout-forgot = zapomniano "{ $name }"

sstv-mosaic-header = Mozaika z odebranych obrazków

sstv-mosaic-nothing = Jeszcze nic nie odebrano — mozaika składa się z obrazków z galerii.

sstv-mosaic-picked = Wybrano { $n } z { $max }, ułożone w tej kolejności — kolejność to położenie w siatce. Każdy obrazek zachowuje kształt; puste miejsca są czarne.

sstv-mosaic-earlier-hint = Przesuń ten obrazek o jedno pole wcześniej

sstv-mosaic-later-hint = Przesuń ten obrazek o jedno pole później

sstv-mosaic-max = { $n } to najwięcej, ile mieści mozaika

sstv-mosaic-compose = Złóż do tego miejsca

sstv-mosaic-compose-hint = Zbuduj mozaikę i wczytaj ją do tego miejsca jako jego obrazek; odebrane oryginały zostają nietknięte

sstv-mosaic-composed = { $n } obrazków złożono do miejsca { $slot }

sstv-clear-picks = Wyczyść wybór

sstv-composed-saved = zapisano

sstv-send = Wyślij

sstv-send-now-hint = Nadaj tę kompozycję teraz

sstv-composed-sending = nadawanie

sstv-forget = Zapomnij

sstv-forget-hint = Opróżnij dokument tego presetu — pasek banera i zwykły podpis znów decydują o jego obrazku

sstv-forget-done = wyczyszczono — baner i podpis wróciły

sstv-copy-to-slot = Kopiuj do miejsca

sstv-copy-to-slot-hint = Daj innemu miejscu ten obrazek i ten tekst, żeby można je było stamtąd wysłać

sstv-copied-into-slot = skopiowano do miejsca { $n }

sstv-word-strip = pasek

sstv-word-text = tekst

sstv-text-size = Rozmiar tekstu

sstv-text-size-hint = Tekst banera jako procent rozmiaru paska. 100% to tyle, ile zawsze było; QSO wymaga, żeby znak był czytelny po zaszumionym dekodzie, a to skaluje litery bez podwyższania paska.

sstv-placement-hint = Wzdłuż której krawędzi rysowany jest pasek. Nakładka wiadomości zaczyna się po przeciwnej stronie, więc baner na dole zostawia górę obrazka na tekst.

sstv-top = Góra

sstv-bottom = Dół

topbar-ptt-hold-hint = Przytrzymaj, żeby nadawać — kliknięcie zatrzaskuje nadawanie, a następne naciśnięcie je zwalnia

topbar-above-the-dial = powyżej

topbar-below-the-dial = poniżej

topbar-step-chip-hint = O ile jedno naciśnięcie przesuwa częstotliwość. Stuknij, żeby przejść na następny krok: 10 Hz, 100 Hz, 500 Hz, 1, 2.5, 5, 6.25, 9, 10, 12.5 i 25 kHz. Wiersz wyłączysz w Ustawienia › UI.

topbar-mem-chip-hint = Kanały pamięci — przywołaj zapisaną częstotliwość

topbar-disp-menu-hint = Panadapter — jego dwie warstwy, ich szybkość i szczegółowość, podtrzymanie szczytów — oraz poziomy wodospadu, opcje widoku i skimmery

topbar-phone-menu-hint = Wszystko, czego nie pokazuje pasek telefonu: pasma, tryby, odbiornik i nadajnik, okna dekodowania, ustawienia i instrukcja

topbar-group-band = Pasmo

topbar-group-system = System

topbar-caption-diversity = Diversity

topbar-group-decode-windows = Okna dekodowania

topbar-group-extras = Dodatki

topbar-grid-tracker-hint = Lokatory — zrobione kwadraty Maidenhead na mapie

topbar-settings-chip-hint = Ustawienia — wzmocnienia urządzenia, anteny, urządzenia audio

topbar-windows-chip-hint =
    ▣  Lewy: przywróć wszystkie okna modułów
    Prawy: lista okien modułów

topbar-manual-chip-hint = Instrukcja (F1)

topbar-module-windows-title = Okna modułów

topbar-wname-panadapter = SP1 — widmo

topbar-wname-aux = SP2 (AUX) — drugie widmo

topbar-wname-panel = Panel obsługi

topbar-wname-controls = Sterowanie RX

topbar-wname-band-menu = Pasmo i tryb

topbar-wname-rotor = Rotor anteny

topbar-wstate-put-back = Przywróć { $name } do tego okna

topbar-wstate-floating-panel-only = Pływanie to stan tylko panelu obsługi — widmo albo konsola mają w tym oknie jedno miejsce

topbar-wstate-float = Wyjmij { $name } z obszaru i niech pływa nad tym oknem

topbar-wstate-no-panel = Brak panelu obsługi w { $mode } — to dotyczy trybu, który go ma

topbar-wstate-own-window = Daj { $name } własne okno, na dowolnym monitorze

topbar-wstate-here-now = { $name } jest teraz tutaj

topbar-dock-all = ZADOKUJ WSZYSTKO

topbar-dock-all-hint = Przywróć wszystkie okna modułów do tego okna

topbar-undock-all = ODŁĄCZ WSZYSTKO

topbar-undock-all-hint = Umieść każdy moduł we własnym oknie — to okno zostaje z widmem i dekoderami

topbar-rx-tx-freq = RX { $rx }   TX { $tx } MHz

topbar-band-dock-hint = ZADOKUJ — trzymaj wybór pasma i trybu otwarty obok wodospadu, zamiast za każdym razem zamykać to okienko

topbar-band-window-hint = OKNO — otwórz wybór pasma i trybu we własnym oknie, tak szerokim, jak chcesz, na dowolnym monitorze obok wodospadu

topbar-band-return-popup-hint = ZADOKUJ — przywróć wybór do okienka górnego paska, które zamyka się po każdym wyborze

topbar-band-window2-hint = OKNO — otwórz wybór we własnym oknie, tak szerokim, jak chcesz, na dowolnym monitorze

topbar-squelch-held-hint = Blokada szumów jest trzymana otwarta. Kliknij, żeby przywrócić poprzednie ustawienie.

topbar-squelch-hold-hint = Kliknij, żeby otworzyć blokadę szumów — sprawdzić, czy coś tam jest — i kliknij ponownie, żeby przywrócić ją dokładnie tak, jak była.

topbar-changed-tone = barwa

topbar-changed-loudness = LOUDNESS

topbar-nr-chip-hint =
    Redukcja szumów: { $strength } — { $engine }
    
    { $advice }
    
    Kliknij, żeby przełączać siłę: Low / Med / High / Off. Silnik jest w wierszu poniżej.

topbar-nr-off-narrow-hint = Redukcja szumów jest wyłączona. W wierszu poniżej jest pięć reduktorów szumów — RNNoise, DeepFilterNet3, spectral-bleach, NR2 i oryginalny spektralny — a kliknięcie tutaj włącza ją z wybraną siłą. Przy fonii zacznij od RNNoise.

topbar-eq-tone-hover = Barwa: niskie { $bass } dB, średnie { $mid } dB, wysokie { $treble } dB

topbar-eq-closed-hover = Barwa — trzypasmowy korektor dźwięku odbioru. Kliknij, żeby otworzyć

topbar-eq-loudness-on = LOUDNESS wł.

topbar-stereo-yields-hint = Stereo WFM jest wyłączone, gdy działa redukcja szumów albo auto-notch — rozmazałyby oba kanały. Wyłącz je, żeby słyszeć stereo

topbar-stereo-playback-hint = Stereo: nagranie gra w obu uszach, tak jak nagrano. Kliknij, żeby wymusić mono

topbar-stereo-mono-recording-hint = To nagranie jest mono — nie ma drugiego kanału do odtworzenia

topbar-preset-edges = { $lo } … { $hi } Hz

topbar-caption-tone = Barwa

topbar-eq-on = wł.

topbar-eq-bass = Niskie

topbar-eq-mid = Średnie

topbar-eq-treble = Wysokie

topbar-eq-remembered = Zapamiętane dla { $mode } — każdy tryb ma swoje.

topbar-loudness-hint = Podbija niskie (i trochę wysokich), gdy ściszasz, żeby cichy głośnik nadal brzmiał pełnie. Działa z korektorem barwy lub bez; przy pełnej głośności nic nie robi i nigdy nie gra głośniej niż pełna głośność. Domyślnie wyłączone i zapamiętywane dla bieżącego trybu.

topbar-caption-record-audio = Nagrywaj dźwięk

topbar-stop-recording-after-min = Zatrzymaj nagrywanie po { $minutes } minutach

topbar-caption-play-back = Odtwórz

topbar-recordings-chip = ▶ NAGRANIA…

topbar-recordings-hint = Odtwórz nagranie do dekoderów — przegapiony obrazek SSTV, słaby sygnał RTTY albo CW, okres FT8 — z wodospadem i logiem dekodów, jakby było w eterze. Radio jest wstrzymane podczas odtwarzania.

topbar-ant-label = ANT

topbar-pwr-label = PWR

topbar-drive-less = mniej

topbar-drive-more = więcej

topbar-fill-hint = Koloruj pasmo pod linią widma, pełne na dole i zanikające ku linii, żeby sygnał wyróżniał się masą, a nie tylko obrysem. Kolor wybiera się w Ustawienia → UI → Linia widma. Nie jest rysowane na powierzchni 3D.

topbar-group-spectrum = Widmo

topbar-group-waterfall = Wodospad

topbar-freeze-on-tx-hint = Zatrzymuj przewijanie wodospadu na czas własnego nadawania i wznawiaj tam, gdzie się skończyło — żeby obraz był ciągłą historią odbioru, a nie blokiem wierszy z Twoją nośną (albo, w radiu wyciszającym odbiornik podczas nadawania, wierszy szumu, którego nie było). Linia widma zostaje bez zmian. Przydatne przy trybie, w którym często nadajesz, żeby nadawanie drugiej stacji nie było spychane z ekranu przez Twoje.

topbar-fft-chip-hint = Poziomy i kontrast wodospadu, rozmiar FFT i kierunek przewijania

topbar-caption-waterfall = Wodospad

topbar-flatten-hint = Wyrównuj poziom szumów w paśmie: odcinek cichszy od sąsiadów jest podnoszony ku ich poziomowi, żeby słaby sygnał był widoczny na zatłoczonym paśmie. Tylko podnosi — nośna nigdy nie jest obniżana — i nigdy o więcej niż 20 dB. Linia widma powyżej zostaje dokładnie taka, jak zmierzona.

topbar-log-swl-hover = Dziennik odbiorów — słyszane stacje, z SINPO/SIO

topbar-programs-hint = Rozkład radiofonii — co nadaje, kiedy i gdzie

topbar-listen-hint = Co jest w tym zakresie, na mapie — wybierz stację, wystrój się na nią, zapisz, co usłyszałeś, i zaloguj

topbar-spots-hint = Spoty na żywo — PSK Reporter (a poza trybem SWL także DX cluster, POTA i SOTA)

topbar-sigid-hint = Co jest na tej częstotliwości? Przewodnik po sygnałach według częstotliwości, trybu i szerokości pasma

topbar-extras-hint = DODATKI — DAB i inne odbiorniki, w oknie, które można odłączyć

topbar-fill-style-caption = linia

topbar-fill-style-hint = Jak cieniowany jest kolor pod linią widma. Sam kolor wybiera się w Ustawienia → UI → Linia widma.

topbar-fill-fixed = STAŁY

topbar-fill-fixed-hint = Jeden kolor, taki sam wszędzie pod linią

topbar-fill-gradient = GRADIENT

topbar-fill-gradient-hint = Pełny na dole widma, zanikający ku górze

topbar-fill-mixed = MIESZANY

topbar-fill-mixed-hint = Pełny w dolnej połowie, zanikający w górnej

topbar-fill-switch-on = Włącz FILL, żeby to ustawić

topbar-nothing = nic

topbar-olivia-unconfirmed = OLIVIA — odbiór działa, nadawanie nie zostało sprawdzone z innymi programami. Ten dekoder czyta inne stacje (potwierdzone w eterze), więc można odebrać QSO Olivią. Nasze nadawanie przechodzi przez nasz własny odbiornik, ale nie zostało odebrane przez fldigi ani MultiPSK, a jedna konwencja znaku różni się od źródeł fldigi — więc sprawdź pierwsze nadawanie, zamiast oczekiwać odpowiedzi.

topbar-dab-bandwidth = DAB / DAB+, sprawdzone w eterze. Zanim pojawi się jakikolwiek dźwięk, potrzebuje 2,5 Msps szerokości na wejściu: przy 1,536 MHz, które zajmuje multipleks, odbiornik jest na granicy swojego ADC i gubi próbki, a dekodowanie DAB wymaga ciągłego strumienia, więc multipleks nigdy się nie złapie i nic nie słychać. Najpierw ustaw częstotliwość próbkowania radia na 2,500 Msps.

topbar-stanag-unproven = STANAG 4285 — tylko odbiór. Identyfikacja jest sprawdzona w eterze: 4285 się łapie, jego ramka 106,67 ms jest mierzona, a bloki odniesienia się zgadzają, więc panel może powiedzieć, co jest na częstotliwości i z jaką szybkością. Czytanie jego *tekstu* nie jest sprawdzone w eterze: kod i przeplot z Aneksu E dokładnie dekodują wygenerowany sygnał, ale żadna stacja z kodowaniem nie została jeszcze odebrana. Zakodowany tekst, który się pojawi, jest prawdziwy; brak tekstu oznacza, że stacja nadaje bez kodowania albo ruch szyfrowany, co jest typowe.

topbar-cis11-unproven = CIS-11 (TORG-11) — tylko odbiór. Rosyjski dalekopis meteorologiczny: 2-FSK 100 bodów, przesunięcie około 500 Hz i 11-bitowy znak z bitem nieparzystości. Sprawdzone jest to, co zmierzono na prawdziwych nagraniach: odbiornik sam znajduje swoje tony i czyta bezczynną transmisję, w której 121 ze 123 znaków ma poprawną parzystość. Nieustalone jest, jak dziesięć bitów danych dzieli się na znaki, więc panel pokazuje bity obok odczytu ITA-2 — a sam ruch jest szyfrowany, co jest typowe.

topbar-thor-unproven = THOR — strona odbiorcza jeszcze nie czyta transmisji z fldigi. Dekoder działa z własnym modulatorem, ale nie odebrano jeszcze żadnej transmisji z eteru ani nagrania wzorcowego, więc traktuj to, co się pojawi, jako tymczasowe.

topbar-mode-not-on-band = { $mode } nie jest używany na { $band } — wybierz pasmo, do którego należy

topbar-radio-classic-hint = RADIO CLASSIC — klasyczny wygląd radia do słuchania radiofonii. Włączenie oddaje mu odbiornik: inne tryby i ich okna są zamykane

topbar-ats-bands-caption = Pasma oferowane przez odbiornik

topbar-ats-band-hover = { $name } — { $mhz } MHz, { $mode } domyślnie. Przestawia odbiornik na to pasmo.

topbar-caption-mode = Tryb

topbar-caption-digital = Cyfrowe

topbar-ats-receive-only = Tylko odbiór — Si4732 demoduluje sprzętowo i nie ma czego kluczować.

topbar-band-forecast-derived =
    { $band }: ≈{ $verdict } ({ $time ->
            [day] dzień
           *[night] noc
        }) — opublikowana ocena grupy { $group }, najbliższy zamiennik; HAMQSL.com nie ocenia samego { $band }. To prognoza, a nie pomiar Twojej własnej trasy.

topbar-keypad-readout-khz = { $digits } kHz

topbar-caption-band-keypad = Klawiatura pasm

topbar-keypad-bands = Pasma

topbar-keypad-bands-hint = Klawisze to nazwy pasm: naciśnij jeden, żeby tam przejść, zostając w bieżącym trybie. Powrót z MHz czyści to, co wpisano.

topbar-keypad-mhz-hint = Wpisz częstotliwość na klawiszach, w kilohercach: 14074 to 14.074 MHz. ENTER ją wysyła, WYCZYŚĆ czyści wpis.

topbar-keypad-key-stay = Zostań w { $mode } i wystrój się na { $mhz } MHz — tam, gdzie się w nim pracuje na { $band }.

topbar-keypad-key-go = Przejdź na { $band }.

topbar-keypad-clear = Wyczyść

topbar-keypad-clear-typing-hint = Wyczyść wpisaną częstotliwość. Klawisze zostają w MHz.

topbar-keypad-clear-bands-hint = Nic nie wpisano — klawisze są na pasmach, gdzie naciśnięcie przechodzi na pasmo.

topbar-keypad-enter = Enter

topbar-keypad-enter-empty-hint = Jeszcze nic nie wpisano. Klawisze są w MHz — najpierw je naciśnij.

topbar-keypad-enter-ok-hint = Wystrój się na { $mhz } MHz i wróć do klawiszy pasm.

topbar-keypad-enter-range-hint = { $mhz } MHz jest poza zakresem odbioru tego radia ({ $ranges } MHz).

topbar-nothing-published = nic nie opublikowano

topbar-tab-listen = SŁUCHAJ

topbar-tab-operate = OPERATE

topbar-listen-tab-note = Ta karta może też ukrywać regulacje nadawania: włącz „ukryj TX na karcie SŁUCHAJ” w Ustawienia → UI

topbar-caption-show-bands = Pokaż pasma

topbar-band-filter-hint = Pokaż na liście poniżej tylko pasma { $filter }. Kliknij ponownie, żeby pokazać wszystkie pasma.

topbar-show-every-band = pokaż wszystkie pasma

topbar-all-chip = WSZYSTKO

topbar-all-chip-hint = Pełny zakres: wyczyść pasmo i pozwól częstotliwości iść dokądkolwiek. To nie to samo co filtr pasm, który tylko zawęża tę listę.

topbar-caption-sw-metre-bands = Pasma radiofoniczne KF

topbar-metre-band-hint = Wystrój się na środek pasma radiofonicznego { $name }

topbar-caption-wideband = Szerokopasmowe

topbar-caption-cb = 11M/CB

topbar-caption-experimental = Eksperymentalne (niesprawdzone)

topbar-caption-receive-modes = Tryby odbiorcze

topbar-wav-hint = Ten sam dźwięk jako nieskompresowany 16-bitowy PCM 48 kHz — około 11 MB na minutę w stereo. Do edytora albo własnego dekodera.

topbar-mode-offset-hint-side = Ten tryb pracuje z sygnałem { $side } częstotliwości strojenia. Liczba to częstotliwość strojenia, bo to ją stroisz; sygnał jest na { $mhz } MHz.

smeter-audio-level-hover =
    Poziom dźwięku: { $dbfs } dBFS{ $over }.
    
    To radio **nie podaje własnego S-metra**, więc to poziom dźwięku, który wysyła — mierzony tutaj, już po AGC i blokadzie szumów radia. Podąża za dźwiękiem, nie za RF: szum na karcie dźwiękowej, bezprzewodowa mysz obok radia albo pompujące AGC zmienią go, choć sygnał się nie zmienił.

smeter-audio-over = (S9 + { $over } dB na skali dźwięku)

spectrum-offset-left = ◀ tony { $hz } Hz

spectrum-offset-right = { $hz } Hz tony ▶

scanner-stopped = zatrzymany

settings-tx-eq = Korektor nadawania

settings-tx-eq-hint = 3-pasmowy korektor parametryczny dźwięku z mikrofonu, przed modulatorem. Tylko tryby foniczne (SSB/AM/FM); tryby cyfrowe i CW niosą dźwięk syntetyzowany albo kluczowany, który do niego nie trafia. Domyślnie wyłączony i płaski po włączeniu, więc włączenie nic nie zmienia w eterze, dopóki któreś pasmo poniżej nie zostanie przestawione. Działa od razu.

settings-tx-eq-low-hint = Tłumi/podbija dudnienie i szumy manipulacji.

settings-tx-eq-mid = Środek

settings-tx-eq-mid-hint = Obecność: wąskie podbicie lub wcięcie gdzieś w paśmie głosu.

settings-tx-eq-high-hint = Jasność/de-esser.

settings-rx-site-station = Na stacji

settings-rx-site-elsewhere = Gdzie indziej

pane-frame = RAMKA

pane-frames = RAMKI

pane-words = SŁOWA

tx-bands-title = Pasma nadawania

tx-bands-note = Ustaw TX na TAK tylko na pasmach, na których to radio naprawdę nadaje. To ma pierwszeństwo przed każdym innym ustawieniem nadawania; TAK nigdy nie znosi innych ograniczeń bezpieczeństwa.

tx-bands-careful = ⚠ Złe pasmo może zniszczyć radio: sprawdź dokładnie każdą opcję.

tx-bands-yes = TAK

tx-bands-no = NIE

tx-bands-confirmed = ✓ Pasma nadawania potwierdzone dla tego radia

tx-bands-ack = Sprawdziłem te pasma z moim radiem

tx-bands-confirm = Potwierdź te pasma

tx-bands-confirm-hint = Najpierw zaznacz pole: potwierdzasz raz dla każdego radia.

tx-bands-check = Sprawdź pasma…

tx-bands-notice-new = Nadawanie jest wyłączone na każdym paśmie. Wybierz pasma, na których to radio nadaje, i potwierdź je raz. Ze względu na ryzyko dla radia sprawdź dokładnie wybrane opcje.

tx-bands-notice-carried = Twoje pasma nadawania zostały przeniesione z poprzedniej wersji. Nadawanie jest zablokowane, dopóki raz ich nie sprawdzisz i nie potwierdzisz. Ze względu na ryzyko dla radia sprawdź dokładnie każdą opcję.

tx-bands-off = Nadawanie wyłączone na { $band }: to pasmo nie jest dozwolone w Twoich ustawieniach, więc Twój nadajnik nie jest przystosowany do nadawania na tym paśmie. (Pokazywane najwyżej { $max } razy w sesji.)

frame-band-tx = PASMO TX

timeshift-strip-label = ⏪ BUFOR I/Q

timeshift-at-live = na żywo

timeshift-behind-live = { $span } za na żywo

timeshift-prev = ⏮ POPRZEDNIA

timeshift-prev-hint = Wróć do poprzedniej transmisji — albo na początek bieżącej, gdy gra już przez chwilę

timeshift-next = DALEJ ⏭

timeshift-next-hint = Przejdź do następnej transmisji w buforze

timeshift-live = NA ŻYWO

timeshift-live-hint = Wróć do najnowszego sygnału, kilka sekund za eterem

timeshift-list = TRANSMISJE ({ $n })

timeshift-list-empty = Jeszcze żadna transmisja nie jest na liście. Pojawia się, gdy blokada szumów się otworzy i znowu zamknie.

timeshift-zoom-all = CAŁOŚĆ

timeshift-zoom-hint = Ile bufora pokazuje oś czasu: całość albo ten zakres wokół miejsca odtwarzania. Lista pokazuje transmisje z osi czasu; kliknięcie osi czasu przewija listę do tej chwili.

timeshift-settings = Bufor I/Q (przesunięcie w czasie)

timeshift-settings-why = Przechowuje surowy sygnał tego odbiornika na dysku, skompresowany bezstratnie, żeby każdą chwilę dało się odtworzyć ponownie — wodospad, demodulator i dekodery — na karcie radia z interfejsem „Odtwarzanie bufora I/Q”. Zapisywany przez całą dobę, więc trzymaj go na dysku twardym (HDD), nie na SSD.

timeshift-remote = Bufor ustawia się na stacji, do której należy to radio.

timeshift-plays-back = To radio odtwarza bufor. Sam bufor prowadzi radio, które odtwarza — włącz go w ustawieniach tamtego radia.

timeshift-enabled = Prowadź bufor I/Q tego odbiornika

timeshift-choose-hint = Wybierz folder, do którego zapisywany jest bufor. Każde radio pisze do własnego folderu radio<N> w nim.

timeshift-free = { $size } wolne

timeshift-drive-hdd = { $drive } to dysk twardy (HDD) — właściwe miejsce na to

timeshift-drive-ssd = ⚠ { $drive } to SSD. Nagrywanie przez całą dobę zapisywałoby na nim około { $tb } TB rocznie, co zużywa pamięć flash. Wybierz folder na dysku twardym (HDD).

timeshift-drive-system = ⚠ { $drive } to dysk systemowy. Bufor zapisywany przez całą dobę nie powinien tam być: wybierz folder na osobnym dysku twardym (HDD).

timeshift-drive-unknown = ⚠ Windows nie mówi, jakim dyskiem jest { $drive } (niektóre obudowy USB to ukrywają). Użyj dysku twardego (HDD) na bufor.

timeshift-keep = Przechowuj

timeshift-record = Nagrywaj

timeshift-continuous = CIĄGLE

timeshift-continuous-hint = Każda próbka, przez całą dobę

timeshift-squelch = TRANSMISJE (SQL)

timeshift-squelch-hint = Tylko gdy blokada szumów jest otwarta — od 3 s przed otwarciem do 2 s po zamknięciu. Blokada szumów musi być ustawiona, inaczej nic nie jest przechowywane.

timeshift-hide-voiceless = Ukryj transmisje cyfrowe bez mowy

timeshift-hide-voiceless-hint = DMR i inne transmisje cyfrowe, w których dekoder nie usłyszał mowy (pakiety danych i sterowania), są pomijane na liście i osi czasu bufora. Nadal są nagrywane; wyłącz to, a znów się pokażą. Oznaczane od tej wersji.

timeshift-hide-quiet = Ukryj transmisje FM i AM bez mowy

timeshift-hide-quiet-hint = Transmisje analogowe, w których detektor mowy nie usłyszał głosu — nośna, kliknięcie, szum, ton, pakiet danych — są pomijane na liście i osi czasu bufora. Nadal są nagrywane; wyłącz to, a znów się pokażą. Głos krótszy niż około sekundy może się nie liczyć. Oznaczane od tej wersji.

timeshift-estimate = Około { $size } na dysku na { $hours } h przy tej częstotliwości próbkowania

timeshift-estimate-range = Około { $low } do { $high } na dysku na { $hours } h przy tej częstotliwości próbkowania (zależy od sygnału)

timeshift-estimate-squelch = { $most } najwyżej — przechowywane są tylko transmisje

timeshift-held-from = · od { $from }

timeshift-writing = Nagrywanie

timeshift-waiting = Czekam na transmisję

timeshift-dropped = { $n } bloków utracono (dysk nie nadążał)

timeshift-play-why = Odtwarza bufor I/Q innego odbiornika jako sygnał tego radia: wodospad, demodulator i dekodery działają ponownie na tym, co odebrano, a częstotliwość podąża za przestrojeniami odbiornika tak, jak się działy. Naciśnij Zastosuj, żeby go otworzyć.

timeshift-play-source = Bufor z

timeshift-play-note = Wybrany odbiornik musi prowadzić bufor: jego Ustawienia → Audio → Bufor I/Q.

multi-pane-side = Pokazuj tę kartę w podziale po stronie

multi-pane-left = Tylko lewy panel

multi-pane-right = Tylko prawy panel

multi-pane-any = Oba panele

multi-hide-tab = Ukryj kartę

multi-hide-tab-hint = Zdejmij kartę tego radia z paska. Radio zostaje dokładnie takie, jakie jest, włączone albo wyłączone, ze wszystkimi ustawieniami. Ustawienia → Radio dalej je pokazują, z przyciskiem UKRYTA, który przywraca kartę.

multi-hide-tab-last = Ostatniej karty na pasku nie można ukryć.

settings-radio-hidden-tab = UKRYTA

settings-radio-hidden-tab-hint = Karta tego radia jest ukryta na pasku okna głównego. Kliknij, żeby ją przywrócić.

tx-off-band = NADAWANIE ZABRONIONE — { $freq } MHz ({ $band }) nie jest zatwierdzonym pasmem nadawania. Zaznacz je i zatwierdź w Ustawienia → Radio → Pasma nadawania.

tx-off-unconfirmed = NADAWANIE ZABRONIONE — pasma nadawania tego radia nie są jeszcze zatwierdzone. Sprawdź je i potwierdź w Ustawienia → Radio → Pasma nadawania.

topbar-preset-right-click = Kliknij prawym przyciskiem, żeby zmienić ten preset

topbar-preset-edit = EDYTUJ PRESET

topbar-preset-label = Etykieta

topbar-preset-label-hint = Co jest napisane na przycisku. Do 8 znaków.

topbar-preset-lo = Dół

topbar-preset-hi = Góra

topbar-preset-use-current = Użyj bieżącego

topbar-preset-use-current-hint = Weź granice filtra, który odbiornik ma teraz

topbar-preset-save = Zapisz

topbar-preset-reset = Resetuj

topbar-preset-reset-hint = Przywróć wbudowany preset tego trybu

topbar-preset-cancel = Anuluj

tx-bands-check-again = SPRAWDŹ PONOWNIE

tx-bands-check-again-hint = Wycofaj potwierdzenie i sprawdź listę ponownie. Zmiana któregokolwiek pasma robi to sama.

topbar-bw-hint-title = Ustaw i zapamiętaj filtr

topbar-bw-hint-body = Kliknij, żeby otworzyć ustawienia filtra. Kliknij prawym przyciskiem przycisk presetu, żeby go zmienić, albo kliknij M+, żeby zapisać bieżące pasmo przepustowe we własnej pamięci.

topbar-preset-memory-hint = Pusta pamięć: kliknij, żeby zapisać tu bieżące pasmo przepustowe, kliknij prawym, żeby je wpisać

sstv-sync-pulses = IMPULSY SYNCHRO

sstv-sync-pulses-hint = Ile impulsów synchronizacji odbiornik chce, zanim zacznie rysować obrazek bez nagłówka VIS: więcej jest stabilniejsze na zaszumionym paśmie, mniej szybciej łapie obrazek, który już trwa. Synchronizacja zawsze zaczyna się od najnowszego impulsu, więc obrazek nic nie traci w żadnym przypadku.

sstv-not-saved-not-a-picture = Ostatnia ramka niezapisana: to był szum, nie obrazek.

sstv-not-saved-no-picture = Ostatnia ramka niezapisana: sygnał nie niósł obrazka.

sstv-save-all = ZAPISUJ WSZYSTKO

sstv-save-all-hint = Zachowuj każdą skończoną ramkę, także te, które odbiornik uznałby za szum. Domyślnie wyłączone: bramka chroni galerię przed szumem z cichego pasma, a to jest sposób na odzyskanie obrazka, którego ledwo widać.

windows-clear = WYCZYŚĆ

windows-clear-sure = NA PEWNO?

windows-clear-hint = Usuń wszystkie kanały pamięci. Kliknij dwa razy; foldery zostają.

topbar-changed-cw-peak = szczyt CW

topbar-caption-cw-peak = Szczyt CW

topbar-apf-width = szerokość

topbar-apf-gain = podbicie

topbar-apf-off-hover = Filtr szczytowy CW (APF) — podnosi sygnał na wysokości tonu CW ponad szum i sąsiadów. Kliknij, żeby otworzyć

topbar-apf-on-hover = Filtr szczytowy CW: szerokość { $width } Hz, podbicie tonu { $gain } dB. Kliknij, żeby zobaczyć ustawienia

topbar-apf-hint = Wyśrodkowany na tonie CW i podąża za nim. Przed AGC; dekodery nadal słyszą sygnał taki, jaki przyszedł.

topbar-apf-rig-audio-hover = Filtr szczytowy CW — niedostępny w tym radiu: słyszysz własny dźwięk radia, a filtr działa na dźwięku demodulowanym tutaj

settings-audio-radio-out-level = Poziom miksera TX

settings-audio-radio-out-level-hint = Poziom odtwarzania ALSA dla urządzenia wyjściowego radia. Zwiększ dla radia USB (SS9900v), żeby zadziałał jego VOX. Tylko Linux.

settings-audio-radio-in-level = Poziom miksera RX

settings-audio-radio-in-level-hint = Poziom nagrywania ALSA dla urządzenia wejściowego radia. Tylko Linux.

settings-general-band-plan = Plan pasm

settings-general-band-plan-built-in = Wbudowany IARU

settings-general-band-plan-germany-nrw = Niemcy (NRW, SWL)

settings-general-band-plan-own = Własny stacji

settings-general-band-plan-hint = Wybierz dołączony plan pasm. Zastępuje bandplan.json; wbudowane tabele IARU są zawsze domyślne.

tx-bands-power-hint = Największa moc, jaką to pasmo daje przy Wysterowaniu na maksimum, w watach. Zostaw —, jeśli nie wiesz.

tx-bands-power-note = Opcjonalne. Radio bez miernika mocy używa tych wartości, żeby pokazać swoją moc nadawania w watach na S-metrze; bez nich pokazuje ustawienie Wysterowania w procentach.

## Etap 2: Ustawienia → Radio

settings-radio-ends-up-dial-offset = Radio ląduje na częstotliwości + przesunięcie, więc transwerter, który sprowadza pasmo w dół do p.cz., ma wartość ujemną: 2 m na p.cz. 28 MHz to -116, bo 144 - 116 = 28. Przeciągaj, żeby korygować po hercu dla oscylatora, który jest lekko odstrojony.

    Przez ten sam konwerter: działa w obie strony, a nadawanie bierze to samo przesunięcie.

    Twoje ustawienie Wysterowania jest pod tym przechowywane, a nie przesuwane, więc wartość używana na KF wraca, gdy częstotliwość opuści pasmo.

settings-radio-interface = Interfejs radia

settings-radio-has-no-interface-yet = To radio nie ma jeszcze interfejsu — wybierz go powyżej i naciśnij Zastosuj / połącz ponownie.

settings-radio-has-no-interface-yet-2 = To radio nie ma jeszcze interfejsu. Można go wybrać powyżej, gdy odpowie komputer, do którego podłączone jest radio.

settings-radio-packet = Radio (packet)

settings-radio-s-settings-are-below = Ustawienia tego radia są poniżej. Przeciągnij, żeby przesunąć je na pasku.

settings-radio-n = radio { $n }

settings-radio-antenna = Antena

settings-radio-which-socket-back-radio-using =
    Którego gniazda z tyłu używa radio — jego własne polecenie ANT, to samo ustawienie co przycisk ANT na panelu.

    Działa od razu i jest to ustawienie radia, a nie kopia trzymana tutaj: gniazdo, na którym jest radio, odczytuje się przy otwarciu sesji.

    Wybór jest pamiętany dla każdego pasma. Przełącz na beam na 2 m i drut na 40, a każda wróci, gdy częstotliwość znów wejdzie w to pasmo — i przy następnym uruchomieniu sdroxide. Kanał pamięci zapisany tutaj też pamięta swoje gniazdo.

settings-radio-receive-antenna = Antena odbiorcza

settings-radio-radio-s-separate-receiving-antenna =
    Osobna antena odbiorcza radia — RX ANT z tyłu — włączana do toru odbioru lub z niego wyłączana. Własne ustawienie radia, to samo co jego przycisk RX ANT.

    Antena na głównym gnieździe i tak zostaje do nadawania: to dodatkowe wejście do odbioru, ramka albo beverage, a nie wybór gniazda.

    W odróżnieniu od anteny powyżej to *nie* jest tutaj pamiętane. Radio samo trzyma to dla każdego pasma, więc sdroxide odczytuje to po każdej zmianie pasma i pokazuje, co mówi radio; tylko zaznaczenie tego pola to zmienia.

settings-radio-receive-path = W torze odbioru

settings-radio-radio-power = Zasilanie radia

settings-radio-switch-radio-itself-off-back =
    Wyłącz samo radio i włącz je ponownie, przez łącze sterujące. To jedyne prawdziwe wł./wył. w programie — a nie własny przełącznik LINK sdroxide, który zamyka połączenie po stronie sdroxide, a radio dalej działa.

    Żeby ponowne włączenie w ogóle dotarło, część sterująca radia musi pozostać aktywna, gdy jest ono wyłączone. Przez sieć robi to Network Control. Przez kabel szeregowy to port CI-V radia, który pozostaje zasilany z sieci w radiu wyłączonym z przodu, a nie odłączonym; sdroxide wysyła przed włączeniem sekwencję budzącą, której wymaga dokumentacja Icoma.

    Wyłączenie kończy dźwięk i mierniki — nie ma za nimi radia — a sdroxide trzyma łącze sterujące otwarte, żeby ponowne włączenie miało dokąd trafić.

settings-radio-on = Wł.

settings-radio-off = Wył.

settings-radio-waiting-configuration-machine-radio-attached = Czekam na konfigurację komputera, do którego podłączone jest radio.

settings-radio-sound-format = Format dźwięku

settings-radio-invert-spectrum = Odwróć widmo

settings-radio-swap-i-q = Zamień I/Q

settings-radio-mirror-panadapter-about-tuned-frequency =
    Odbij panadapter względem strojonej częstotliwości, dla radia, które na karcie dźwiękowej podaje I i Q odwrotnie. Objaw to wodospad pełen przekonujących sygnałów, które wszystkie są po złej stronie częstotliwości, a SSB wychodzi na przeciwnej wstędze — zamiana dwóch kabli na karcie dźwiękowej naprawiłaby to tak samo.

    Tylko odbiór: nadawanie przekazuje radiu jeden rzeczywisty sygnał dźwiękowy, który nie ma wstęgi do odwrócenia.

settings-radio-i-q-sample-rate = Częstotliwość próbkowania I/Q

settings-radio-how-fast-radio-s-i =
    Z jaką szybkością pracuje karta dźwiękowa I/Q radia — a więc ile pasma pokazuje panadapter, bo strumień kwadraturowy obejmuje całą swoją częstotliwość próbkowania: 48 kHz daje ±24 kHz po obu stronach częstotliwości, 192 kHz daje ±96.

    Ostatnie słowo ma karta. Karta, która nie umie wybranej tu szybkości, zostanie otwarta na najbliższej, jaką umie, a panadapter będzie o tyle węższy — log mówi o tym przy starcie, gdy tak się stanie.

    Szybsza karta to też więcej pracy: komputer ma proporcjonalnie mniej czasu na jej opróżnianie, a jeśli nie nadąża, gubi próbki. Objawia się to rwącym dźwiękiem, choć wodospad wygląda idealnie, i to też trafia do logu. Jeśli to widzisz, zejdź o stopień.

settings-radio-t-48-khz-24-khz = 48 kHz (±24 kHz)

settings-radio-t-96-khz-48-khz = 96 kHz (±48 kHz)

settings-radio-t-192-khz-96-khz = 192 kHz (±96 kHz)

settings-radio-t-384-khz-192-khz = 384 kHz (±192 kHz)

settings-radio-i-q-centre-offset = Przesunięcie środka I/Q

settings-radio-how-far-radio-s-i =
    O ile wyjście I/Q radia jest wyśrodkowane powyżej jego własnej częstotliwości, dla radia, którego p.cz. odbioru przesunięto z zera — w Elecrafcie MENU:RX SHFT ustawione na 8.0 zamiast NOR, co zabiera częstotliwość z prążka DC miksera (i sprawia, że silna pobliska stacja SSB/AM nie jest detekowana jak AM).

    To nie konwerter: radio nadal pokazuje i nadaje na prawdziwej częstotliwości, a nic stąd nigdy do niego nie jest wysyłane. To tylko mówi, gdzie leżą próbki na karcie dźwiękowej, a strumień jest przesuwany z powrotem na częstotliwość przy odbiorze.

    Zostaw 0, chyba że włączyłeś taką pozycję w menu. Jeśli sygnały lądują o podwójne przesunięcie dalej, znak jest odwrotny.

settings-radio-iq-correction = Korekcja IQ

settings-radio-cancel-mirror-image-every-signal =
    Usuwa lustrzane odbicie każdego sygnału i prążek DC na środku wodospadu.

    Wyjście I/Q radia to dwa tory analogowe, które nigdy nie mają dokładnie równego wzmocnienia ani dokładnie 90° przesunięcia, a to zostawia kopię każdego sygnału odbitą względem strojonej częstotliwości, zwykle o 30-40 dB słabszą — wystarczająco silną, żeby wyglądać jak stacja, której nie ma, i być jako stacja dekodowana. Radia z potencjometrami równowagi na panelu ustawiają właśnie to; tutaj jest to mierzone z odbieranego szumu i nie wymaga ustawień.

    Zostaw włączone. Wyłącz, jeśli słuchasz AM dostrojonego dokładnie na nośną — nośna to DC, więc znika razem z prążkiem — albo żeby sprawdzić, czy sygnał jest prawdziwy, patrząc, czy przetrwa.

settings-radio-cancel-mirror-images = Usuwaj lustrzane odbicia

settings-radio-dc-notch = Wycięcie DC

settings-radio-widen-hole-taken-out-middle =
    Poszerza dziurę wycinaną na środku zakresu, dla radia, którego prążek środkowy jest szerszy niż wycinany pod nim offset.

    0 zostawia zwykłe wycięcie, szerokie na kilkadziesiąt herców, które usuwa offset bez ruszania czegokolwiek innego. Zwiększ, a razem z nim odchodzi dół zakresu: filtr górnoprzepustowy pierwszego rzędu, 3 dB w dół przy ustawionej tu wartości i bardziej poniżej.

    Jest wyśrodkowany tam, gdzie wyśrodkowane jest I/Q radia, czyli na częstotliwości, chyba że przesunięcie powyżej go przeniosło — więc wszystko, co jest tam dostrojone, też odchodzi. Nuta CW 600 Hz mieści się w ustawieniu 600 Hz.

settings-radio-panadapter-bw = Panadapter BW

settings-radio-cat-family = Rodzina CAT

settings-radio-rigctld-address = Adres rigctld

settings-radio-host-port-running-hamlib-rigctld =
    host:port działającego rigctld z Hamlib — 127.0.0.1:4532 to jego domyślny, na tym komputerze.

    Uruchom go na przykład tak: `rigctld -m 2028 -r /dev/ttyUSB0 -s 38400`, gdzie -m to numer modelu Hamlib Twojego radia (`rigctl -l` je wypisuje).

    To opcja uniwersalna: obsługuje częstotliwość, tryb, PTT, moc, S-metr i SWR, i nic więcej. Tam, gdzie do Twojego radia pasuje któraś z natywnych rodzin powyżej, robi ona więcej — kluczowanie z bufora tekstu radia, filtr odbioru i skale mierników dla konkretnego modelu.

settings-radio-flrig-address = Adres flrig

settings-radio-host-port-running-flrig-127 =
    host:port działającego flrig — 127.0.0.1:12345 to jego domyślny, na tym komputerze. flrig udostępnia XML-RPC zawsze, gdy działa; port jest w jego Config → Setup → Server.

    Jak opcja Hamlib, to steruje programem pośredniczącym, a nie radiem, ale przez własny sterownik flrig dla danego modelu — w wielu radiach jego obsługa mocy i filtrów jest wierniejsza. Obsługuje częstotliwość, tryb, PTT, moc nadawania (w pełnych watach), szerokość pasma odbioru, S-metr, SWR i moc wyjściową. CW kluczuje przez własny port cwio flrig, który trzeba skonfigurować w samym flrig.

settings-radio-serial-port = Port szeregowy

settings-radio-select = — wybierz —

settings-radio-baud = Szybkość (baud)

settings-radio-data-bits = Bity danych

settings-radio-parity = Parzystość

settings-radio-stop-bits = Bity stopu

settings-radio-force-rts = Wymuś RTS

settings-radio-force-dtr = Wymuś DTR

settings-radio-ptt-method = Sposób PTT

settings-radio-how-transmit-keyed = Jak kluczowane jest nadawanie.

settings-radio-how-transmit-keyed-network-link = Jak kluczowane jest nadawanie. Łącze sieciowe nie ma linii sterujących, więc DTR i RTS niczego tu nie kluczują — użyj CAT, który prosi program pośredniczący o kluczowanie radia, albo VOX.

settings-radio-mode-control = Sterowanie trybem

settings-radio-digimode-mode = Tryb dla trybów cyfrowych

settings-radio-what-put-radio-mode-sdroxide =
    Na co przełączyć radio w trybie, który sdroxide moduluje przez kartę dźwiękową. „DIGI” wybiera pozycję DATA/PKT radia, która bierze dźwięk nadawania z wejścia USB lub ACC, z pominięciem przetwarzania mowy toru mikrofonowego; „USB” zostawia zwykłą wstęgę, dla radia już ustawionego do modulacji SSB z wejścia danych albo w ogóle bez pozycji DATA.

    Obejmuje każdy tryb cyfrowy — FT8, FT4, PSK, RTTY, SSTV i resztę — oraz CW wysyłane jako „Karta dźwiękowa”, i dla nich ma pierwszeństwo przed Sterowaniem trybem. SSTV jest tym, którego wstęga zależy od pasma, więc tam oznacza pozycję DATA na tej wstędze: USB-D powyżej 40 m, LSB-D na 40 m i niżej. SSTV-FM się do tego nie zalicza — nośna FM nie ma wstęgi do wyboru.

settings-radio-cw-keying = Kluczowanie CW

settings-radio-how-cw-panel-s-keyer =
    Jak nadaje klucz panelu CW. „Klucz radia” przełącza radio na CW i przekazuje mu tekst do nadania jego własnym kluczem. Używa szybkości klucza radia (ustawianej z WPM panelu), a w Yaesu wysyła przez pamięć klucza 1, nadpisując to, co w niej było.

    Wymaga włączonego break-in w radiu, co sdroxide sam włącza przy każdej wiadomości w Icomie, Yaesu i Kenwoodzie — radio z wyłączonym break-in przyjmie wiadomość i nic nie nada. Zostaje potem włączony, a pełny break-in nigdy nie jest zmniejszany do semi.

    „Karta dźwiękowa” wysyła zamiast tego kluczowany sidetone jako dźwięk (MCW), ton na częstotliwość + wysokość tonu — a ponieważ radio w CW całkowicie ignorowałoby kartę dźwiękową, wybór CW podąża wtedy za ustawieniem Trybu dla trybów cyfrowych (USB, DATA albo Sterowane przez radio), zamiast przełączać radio na CW. Wybierz tam „Sterowane przez radio” dla radiów, których pozycji danych nie da się wybrać przez CAT (U-D w Xiegu), i sam ustaw radio na niej, jak przy FT8.

settings-radio-poll-rate = Częstotliwość odpytywania

settings-radio-how-often-radio-asked-what =
    Jak często radio jest pytane, co robi — o częstotliwość, tryb i mierniki. To ta połowa łącza sterującego, która biegnie od radia z powrotem do sdroxide: przekręć gałkę VFO radia albo zmień tryb na panelu, a odczyt, pasmo i panadapter podążą za tym w ciągu jednego odpytania.

    To też cały ruch sterujący, jaki generuje ta strona, a w nowoczesnym Icomie ten ruch nie jest darmowy: port CI-V i karta dźwiękowa siedzą za jednym hubem USB wewnątrz radia, więc ramki, o które tu prosimy, to czas magistrali, którego nie dostaje dźwięk — słychać to jako przerwy, które wyglądają na błąd DSP, a nim nie są. Domyślne 2 Hz to pół sekundy za gałką i na tyle mało, żeby nie przeszkadzać dźwiękowi. Zwiększ tam, gdzie port sterujący jest osobnym urządzeniem (osobny adapter USB-szeregowy, sieciowy rigctld); zmniejsz, jeśli dźwięk radia się rwie.

    Icom z włączonym w jego menu CI-V Transceive nie potrzebuje tego dla częstotliwości: zgłasza gałkę w chwili, gdy się rusza, a sdroxide wstrzymuje odpytywanie częstotliwości, gdy tylko to zobaczy — i wznawia je, jeśli radio kiedykolwiek ruszy się bez zgłoszenia.

    Ta częstotliwość dotyczy strojenia. Tryb jest odpytywany tylko przy co czwartym odpytaniu, bo to ustawienie, które zmienia się kilka razy w ciągu wieczoru, a nie podąża za gałką.

settings-radio-send-command = Polecenie nadawania

settings-radio-which-transceiver-generation-keys-rig =
    Która generacja transceiverów kluczuje radio, dla sposobu PTT „CAT”. Obie różnie rozumieją parametr TX, a nic na łączu ich nie odróżnia, więc wybierz pasującą do Twojego radia.

    „Styl TS-2000 (TX;)” — TS-480, TS-570, TS-870, TS-2000: zwykłe nadawanie, na głównym paśmie.

    „Styl TS-590 (TX1;)” — TS-590S/SG, TS-890, TS-990: DATA SEND, które kluczuje z aktywnym wejściem dźwięku ACC2/USB. W tych radiach zwykłe nadawanie wybiera zamiast tego mikrofon i wycisza dźwięk nadawany przez sdroxide.

    Źle ustawione: TS-590 nadaje ciszę — ale TS-2000 nadaje na paśmie podrzędnym, czyli na zupełnie innym paśmie.

settings-radio-radio = Radio

settings-radio-k3-k3s-kx3-kx2-k4 = K3 · K3S · KX3 · KX2 · K4

settings-radio-one-profile-covers-family-k3 =
    Jeden profil obejmuje całą rodzinę: zestaw poleceń K3, na który odpowiadają KX3, KX2 i K4. Nie ma tu czego wybierać — ile watów obejmuje suwak Wysterowania (12 w gołym KX2 lub KX3, 110 z KPA3 albo KXPA100) jest odczytywane z zapytania radia o moduły opcjonalne przy otwarciu portu.

    Zwróć uwagę na szybkości powyżej: K3, K3S, KX3 i KX2 nie pracują szybciej niż 38400, a radio ustawione poniżej wybranej tu szybkości w ogóle nie odpowiada.

settings-radio-transmit-input = Wejście nadawania

settings-radio-where-radio-takes-transmit-audio =
    Skąd radio bierze dźwięk do nadawania — polecenie TI radia, czyli menu 32 „TX IN” na panelu. Ustawiane przy otwarciu portu.

    „Dźwięk USB” to to, dzięki czemu ten interfejs działa: FDM-DUO nadaje to, co sdroxide wkłada do jego karty dźwiękowej USB. Radio zostawione na „Mikrofon” nadaje zamiast tego pokój, a nic na ekranie o tym nie mówi.

    „Auto” pozwala wybrać radiu — mikrofon przy naciśnięciu PTT na mikrofonie, port USB przy kluczowaniu przez CAT lub RTS.

    „Zostaw jak w radiu” w ogóle nie wysyła TI, dla operatora, który ustawia to na panelu.

settings-radio-which-two-sockets-back-receiver =
    Na którym z dwóch gniazd z tyłu słucha odbiornik — polecenie AN radia, czyli menu 31 „ANTENNAS” na panelu i wskaźnik „ANT 1 2” na jego wyświetlaczu.

    „RTX” to jedna antena do obu rzeczy, na gnieździe typu M, które też przenosi nadawanie. „Tylko RX” przenosi odbiór na drugie gniazdo, a nadawanie zostawia na RTX — antena odbiorcza, ramka albo beverage, przy beamie nadal na nadajniku.

    Działa od razu i jest odczytywane z radia przy otwarciu portu: to własne ustawienie radia, a nie kopia trzymana tutaj.

settings-radio-one-profile-covers-both-there =
    Jeden profil obejmuje oba. Nie ma tu czego wybierać — radio samo się przedstawia przy otwarciu portu.

    To tylko połowa CAT: steruje częstotliwością, trybem, PTT, S-metrem, SWR i mocą nadawania przez port CAT USB radia, a dźwięk bierze z jego portu USB Audio. Trzeci port USB FDM-DUO przenosi szerokopasmowe I/Q, którego ten interfejs nie czyta — do tego wybierz powyżej interfejs ELAD.

    Zwróć uwagę na szybkość: menu 70 „CAT BAUD” w radiu musi się zgadzać, a fabrycznie jest 38400.

    CW kluczuje się kluczem albo manipulatorem radia. FDM-DUO nie ma polecenia przyjmującego tekst, więc panel CW nie może go kluczować przez CAT.

settings-radio-one-profile-covers-range-qrp =
    Jeden profil obejmuje całą serię: własny zestaw poleceń QRP Labs, który jest podzbiorem zestawu Kenwooda TS-480 z wieloma dodatkami. Nie ma tu czego wybierać — radio przedstawia się i podaje wersję firmware przy otwarciu portu, a od wersji zależy, czy w ogóle pytamy o odczyt zabezpieczenia SWR.

    To nie profil Kenwooda: w QMX polecenie PC to MIERNIK mocy, a nie regulacja mocy, więc radio sterowane jak Kenwood miałoby odczyt miernika zapisywany, jakby był ustawieniem, a MD8 — tryb Kenwooda — to tu strojenie SWR.

    Moc nadawania ustawia się w radiu. Nie ma na nią polecenia CAT, więc suwak Wysterowania sięga tylko poziomu dźwięku idącego do karty dźwiękowej.

    Filtr odbioru też należy do radia: podaje szerokość wynikającą z trybu (3,2 kHz w Digi, 300 Hz w CW) i nie oferuje niczego do jej zmiany.

settings-radio-baud-rate-ignored-port-usb = Szybkość jest ignorowana — port jest USB

settings-radio-qmx-serves-own-virtual-com =
    QMX udostępnia przez USB własne wirtualne porty COM, więc ustawiona powyżej szybkość nie ma wpływu na żadną stronę. Udostępnia do trzech portów; jeśli radio nic nie odpowiada, najprawdopodobniej to zły port.

    Jedna rzecz w porcie ma znaczenie: wysłany do niego znak powrotu karetki przełącza radio w tryb terminala na resztę sesji. sdroxide nigdy go nie wysyła — ale program terminalowy zostawiony otwarty na tym samym porcie tak, i CAT przestaje działać w tej samej chwili.

settings-radio-i-q-mode-switched-radio = Tryb I/Q jest włączany w radiu

settings-radio-radio-s-sound-card-carries =
    Karta dźwiękowa radia przenosi albo zdemodulowany dźwięk, albo surowe I/Q widziane przez jego ADC, a sdroxide przy otwarciu portu ustawia to, o co prosi Format dźwięku powyżej (polecenie Q9 radia, pozycja menu „IQ mode”).

    Przesunięcie środka i częstotliwość próbkowania powyżej ustawiono na to, czego potrzebuje QMX: jego odbiornik to superheterodyna z p.cz. 12 kHz, więc syntezer stoi 12 kHz poniżej częstotliwości, a wszystko na karcie jest 12 kHz powyżej środka zakresu. Karta pracuje z 48 kHz, co daje panadapter szeroki na 48 kHz.

    W CW radio przesuwa tę p.cz. o dalsze ~700 Hz, za czym jedna liczba nie nadąży — dodaj to ręcznie, jeśli używasz panadaptera z radiem w CW. W Digi, gdzie zwykle stoi radio używane jako odbiornik I/Q, nie ma czego dodawać.

    QRP Labs zaznacza, że tryb I/Q nie nadaje się do WSJT-X i innych programów oczekujących zdemodulowanego dźwięku; tutaj demodulacja odbywa się po tej stronie, więc się nadaje.

settings-radio-rs-hfiq-5-w-hf = RS-HFIQ (transceiver KF 5 W)

settings-radio-hobbypcb-s-rs-hfiq-there =
    RS-HFIQ firmy HobbyPCB. Nie ma tu czego wybierać: profil to cały zestaw poleceń radia, a wersja firmware jest zapisywana w logu przy otwarciu portu.

    Łącze sterujące przenosi dwie rzeczy i nic więcej — gdzie ustawić oscylator i czy nadawać. Nie ma polecenia trybu, mocy, filtra, blokady szumów ani miernika, bo radio nic z tego nie ma. Cała reszta należy do sdroxide: to, co przychodzi z karty dźwiękowej, to zespolone pasmo podstawowe wyśrodkowane na częstotliwości, więc tryb, filtr i modulacja dzieją się po tej stronie.

    Polecenie częstotliwości obejmuje 3–30 MHz. Poproś o cokolwiek spoza tego, a radio odmówi i zostanie tam, gdzie jest; log o tym powie.

    CW jest kluczowane jako dźwięk przez tor nadawania — to radio nie ma klucza przyjmującego tekst. (Ma wewnętrzny generator CW; sdroxide nigdy go nie używa, zgodnie z zaleceniem samego firmware.)

settings-radio-sound-format-baud-ptt-are = Format dźwięku, szybkość i PTT należą do radia, to nie są ustawienia

settings-radio-all-three-have-been-filled =
    Wszystkie trzy zostały wypełnione i żadne z nich nie jest preferencją:

    • Format dźwięku to I/Q (stereo) — karta przenosi zespolone pasmo podstawowe i nic więcej.
    • 57600 bodów, 8N1 — jedyna szybkość firmware, bez menu do zmiany. Każda inna to ciche łącze, więc jest ustawiana na sztywno przy otwarciu portu.
    • PTT przez CAT — polecenie *X to jedyny przełącznik nadawania, jaki ma interfejs.

    Przesunięcie środka ustawiono na zero: syntezer pracuje z czterokrotnością częstotliwości do detektora kwadraturowego, więc środek zakresu to częstotliwość strojenia. Ustaw częstotliwość próbkowania powyżej na tę, z jaką naprawdę pracuje Twoja karta dźwiękowa; to od niej zależy szerokość panadaptera.

settings-radio-dl2man-pe1nnz-s-pocket-qrp =
    Kieszonkowy transceiver QRP DL2MAN/PE1NNZ i otwarte firmware uSDX, z którego wyrósł. Emuluje Kenwooda TS-480, ale podzbiór jest skromny: odpowiada tylko na częstotliwość, tryb, PTT i zerowanie RIT/XIT. Bez S-metra, bez SWR, bez regulacji mocy, bez VFO B, bez splitu i bez klucza CAT, więc suwak Wysterowania i mierniki nic nie robią przez CAT — jedyną regulacją nadawania jest poziom dźwięku.

    CW jest kluczowane jako dźwięk (MCW) przez wstęgę albo kluczem lub manipulatorem w radiu; nie ma polecenia przyjmującego tekst.

settings-radio-audio = Dźwięk

settings-radio-tr-usdx-has-no-sound =
    (tr)uSDX nie ma własnej karty dźwiękowej i ma dwa sposoby, żeby go było słychać, a który jest właściwy, zależy od Twojej stacji, a nie od radia.

    „Jeden kabel” bierze dźwięk z samego łącza szeregowego CAT — własny 8-bitowy strumień radia, tym samym kablem USB co sterowanie, bez podłączania czegokolwiek więcej. Haczyk to firmware: nie przyjmie polecenia CAT, gdy strumień działa (polecenie wysłane do strumienia go nie wstrzymuje, tylko zabija), więc ten tryb nigdy nie odpytuje. Strojenie i zmiany trybu są wysyłane, gdy je robisz, każde zatrzymuje na chwilę strumień i uruchamia go ponownie, więc przy każdej zmianie spodziewaj się krótkiej przerwy; gdy tylko słuchasz, nic nie jest wysyłane. Gałka i tryb samego radia też nie są śledzone — nie ma odczytu, którym można by je śledzić — więc steruj nim stąd.

    „Karta dźwiękowa USB” bierze dźwięk z zewnętrznej karty dźwiękowej podłączonej do gniazda 3,5 mm głośnika/mikrofonu radia i zachowuje się jak każde inne radio CAT: odpytywanie częstotliwości działa, więc gałka i tryb radia są śledzone. Kartę wybierz poniżej w Dźwięk radia.

    Oba tryby otwierają port z DTR w stanie wysokim: DTR adaptera szeregowego jest podłączony do resetu radia, więc otwarcie portu go restartuje, a pierwsza sekunda czy dwie są ciche, zanim wstanie. DTR nigdy nie jest używany do kluczowania.

settings-radio-radio-model = Model radia

settings-radio-which-icom-two-things-ci =
    Który Icom, ze względu na dwie rzeczy, których CI-V nie robi jednakowo we wszystkich.

    Adres transceivera poniżej jest wypełniany na tej podstawie: każdy model ma fabrycznie inny, a ramka wysłana na zły adres jest po prostu ignorowana — radio nic nie odpowiada i nigdzie nie ma błędu, który by mówił dlaczego.

    Decyduje to też, czy sdroxide może wybrać tryb DATA. W CI-V USB i USB-DATA to ten sam bajt trybu, a odróżnia je osobne polecenie; bez niego nadawanie w trybie cyfrowym idzie przez wejście mikrofonowe, z przetwarzaniem mowy i filtrem SSB radia w torze.

    „Inny” zostawia adres Tobie i w ogóle nie wysyła polecenia trybu DATA.

settings-radio-radio-id-hex = ID radia (hex)

settings-radio-show-radio-s-spectrum-scope = Pokazuj skop widma radia

settings-radio-scope-span = Zakres skopu

settings-radio-how-wide-sweep-radio-keeps = Jak szeroko przemiatać. Radio trzyma ten zakres, który ostatnio wybrano na jego ekranie — często kilka kHz. Ustawienie zakresu tutaj przełącza też skop w tryb środkowy, więc podąża za częstotliwością. Zmienia to również wyświetlacz samego radia; „Jak w radiu” zostawia go w spokoju.

settings-radio-press-apply-reconnect-switch-without = Naciśnij „Zastosuj / połącz ponownie”, żeby przełączyć bez restartu.

settings-radio-radio-audio-sound-card = Dźwięk radia (karta dźwiękowa)

settings-radio-devices = Urządzenia

settings-radio-discover = Wykryj

settings-radio-no-devices-press-discover = brak urządzeń — naciśnij Wykryj

settings-radio-manual-ip = Ręczny IP

settings-radio-optional-e-g-192-168 = opcjonalnie, np. 192.168.1.50

settings-radio-sample-rate = Częstotliwość próbkowania

settings-radio-receiver-ddc = Odbiornik (DDC)

settings-radio-protocol-2-board-carries-several = Płytka Protocol 2 ma kilka niezależnie strojonych odbiorników (DDC) na jednym połączeniu — uruchom to radio na DDC1, a inne radio, pod tym samym adresem, na DDC2. Nadajnik należy do radia na DDC1. Płytki Protocol 1 mają tylko DDC1.

settings-radio-lna-gain = Wzmocnienie LNA

settings-radio-front-end-gain-hermes-lite = Wzmocnienie wejścia Hermes-Lite 2. Działa od razu — bez ponownego łączenia — i jest zapamiętywane jako poziom, od którego startuje radio. Za wysokie przesteruje ADC i całe pasmo wygląda na zniekształcone; za niskie, i odbiornik głuchnie.

settings-radio-overload-protection = Ochrona przed przesterowaniem

settings-radio-back-lna-gain-off-itself =
    Samo zmniejsza wzmocnienie LNA, gdy płytka zgłasza przepełnienie ADC, i podnosi je z powrotem, gdy ustanie.

    Hermes-Lite 2 próbkuje całe 0-38 MHz jednym 12-bitowym przetwornikiem, bez miksera i bez preselektora przed nim, więc stacja radiofoniczna pasmo dalej może go przepełnić, choć na oglądanym paśmie nic złego nie widać — poziom szumów rośnie, wszystko się intermoduluje, a dekodery stają. Płytka o tym wie, a to na to reaguje.

    Domyślnie wyłączone: przestawia regulację, którą ustawiłeś. Podczas nadawania nic się nie dzieje.

settings-radio-wind-gain-back-when-adc = Zmniejszaj wzmocnienie, gdy ADC się przepełnia

settings-radio-applies-apply-reconnect-main-window = Działa po Zastosuj / połącz ponownie. Suwak Wzmocnienia w głównym oknie pokazuje wzmocnienie, z jakim płytka naprawdę pracuje, więc podąża za pętlą i widać, co robi; suwak powyżej to poziom, od którego startuje radio, i pętla go nie nadpisuje.

settings-radio-how-far-gain-moves-each = O ile za każdym razem zmienia się wzmocnienie, w dB. Jeden to krok, jaki ma rejestr wzmocnienia płytki.

settings-radio-attack-decay = {"  "}Atak / zanik

settings-radio-how-often-gain-may-come =
    Jak często wzmocnienie może spadać, gdy przetwornik jest przepełniony, i jak często może wracać, gdy przepełnienie ustało.

    Te dwie wartości celowo różnią się stukrotnie. Wycofuj się natychmiast: każda milisekunda przepełnienia to odbiornik pełen intermodulacji. Wracaj powoli: cokolwiek je spowodowało — sąsiad, który nadaje, nadawca radiofoniczny wchodzący o zmierzchu — zwykle nie zniknęło, a pętla wracająca tak szybko, jak się wycofuje, spędziłaby wieczór, oscylując wokół progu. 100 ms i 10 s na decybel to to, czego używały Auto S-Att w PowerSDR i HermesIntf N1GP.

settings-radio-range = {"  "}Zakres

settings-radio-lowest-highest-gain-loop-may = Najniższe i najwyższe wzmocnienie, jakiego może używać pętla, w dB. Górna granica powstrzymuje ją przed decydowaniem, jak czuły ma być Twój odbiornik; dolna to miejsce, w którym mówisz, że poniżej pewnego punktu przesterowanie to cudzy problem, a odpowiedzią jest filtr, a nie kolejne dwadzieścia decybeli.

settings-radio-filter-board = Płytka filtrów

settings-radio-accessory-board-hermes-lite-2 = Płytka dodatkowa na złączu J16 Hermes-Lite 2 (albo na wyjściach otwarty kolektor dowolnej innej płytki openHPSDR — także Protocol 2). „N2ADR” wybiera jeden przekaźnik na pasmo; „Kod pasma Alex / Hermes” podaje numer pasma na wyjścia 1-4, czego oczekują płytka Alex w ANAN, Zeus SDR, HiQSDR i Quisk. „Własny” otwiera poniżej tabelę, w której sam określasz siedem wyjść, pasmo po paśmie, przy odbiorze i nadawaniu — dla przełącznika antenowego, dekodera pasm wzmacniacza albo czegokolwiek, do czego nie pasuje żaden preset; każdy preset można do niej wlać jako punkt wyjścia. Zostaw „Brak”, chyba że coś naprawdę jest podłączone: te siedem pinów to uniwersalne wyjścia z otwartym kolektorem, a operatorzy podłączają do nich też PTT wzmacniacza, przekaźniki antenowe i przełączanie transwerterów. Sterowanie nimi danymi pasma zaczęłoby uruchamiać to, co jest podłączone. Działa po Zastosuj / połącz ponownie.

settings-radio-io-board-rx-input = Wejście RX płytki IO

settings-radio-where-n2adr-hl2ioboard-takes-receive = Skąd płytka N2ADR HL2IOBoard bierze sygnał do odbioru. Sama płytka jest wykrywana automatycznie i nie wymaga ustawień; to istnieje tylko dla operatorów, którzy podłączyli jej własne gniazda SMA. W przeciwnym razie zostaw „Własne wejście radia” — wybranie J9 płytki IO bez niczego podłączonego ogłusza odbiornik. Działa po Zastosuj / połącz ponownie. Przy ustawieniu któregoś J9 wejścia pojawiają się też w regulacji ANT i są pamiętane dla każdego pasma.

settings-radio-power-amplifier = Wzmacniacz mocy

settings-radio-use-hermes-lite-2-s = Używaj wbudowanego wzmacniacza Hermes-Lite 2

settings-radio-default-what-you-want-unless = Domyślnie włączone i tego chcesz, chyba że z wyjścia małej mocy RF1 płytki sterowany jest zewnętrzny wzmacniacz. Po wyłączeniu radio nadal kluczuje — przekaźnik T/R się przełącza, a płytka dodatkowa podąża — ale gniazdo antenowe nie daje żadnej mocy, a przekaźnik jest celowo trzymany w odbiorze. Ignorowane na płytkach innych niż Hermes-Lite.

settings-radio-mirror-board-s-spectrum-about = Odbijaj widmo płytki względem strojonej częstotliwości, przy nadawaniu i odbiorze. Domyślnie włączone: Hermes-Lite 2 tego potrzebuje. Wyłącz tylko wtedy, gdy sygnały pojawiają się po złej stronie częstotliwości i nic się nie dekoduje — objaw to wodospad pełen przekonujących śladów, a SSB ląduje na złej wstędze i FT8 nie daje żadnych dekodów.

settings-radio-frequency-correction = Korekcja częstotliwości

settings-radio-crystal-tcxo-error-ppm-applied = Błąd kwarcu/TCXO w ppm, stosowany do RX i TX. Działa od razu.

settings-radio-ppm = {" "}ppm

settings-radio-transmit-buffer = Bufor nadawania

settings-radio-how-far-ahead-real-time = O ile przed czasem rzeczywistym dźwięk nadawania jest podawany do płytki przez sieć, zanim sdroxide zwolni, żeby się z nim zgrać. Sama płytka nie ma takiego bufora — to tylko poszerza własny zapas sdroxide. Zwiększ na łączu WiFi albo VPN, gdzie niska wartość domyślna (właściwa dla bezpośredniego połączenia kablowego) to za mały zapas na wahania i nadawany dźwięk lub PTT się zacina; więcej to większe opóźnienie nadawania. Działa po ZASTOSUJ, które łączy się ponownie z płytką.

settings-radio-puresignal = PureSignal

settings-radio-adaptive-predistortion-linearise-transmitter-sample = Adaptacyjna predystorsja: linearyzuje nadajnik na podstawie próbki tego, co naprawdę wyemitował, dając o dwadzieścia kilka decybeli mniej intermodulacji przy tej samej mocy. Torem sprzężenia jest odbiornik — płytka odbiera dalej podczas nadawania — więc sprzęgacz kierunkowy i tłumik muszą podać próbkę wyjścia wzmacniacza na wejście, którego przełącznik T/R nie odcina przy nadawaniu. W Hermes-Lite 2 to gniazdo PureSignal płytki IO, z ustawionym odpowiednio wejściem odbioru powyżej; na płytce bez niego port RX w ANAN albo zewnętrzny przekaźnik, który włącza sprzęgacz na czas nadawania. Czytany jest ten odbiornik — płytka z drugim ADC nie może użyć RX2 jako odczepu sprzężenia, niezależnie od tego, jak kieruje go jej firmware. Gdy nic nie jest podłączone, pętla nigdy się nie łapie, a nadajnik zostaje dokładnie taki, jaki byłby. Działa po Zastosuj / połącz ponownie i tylko w radiu, do którego należy nadajnik (DDC1).

settings-radio-correct-transmitter-receiver-s-own = Koryguj nadajnik na podstawie sprzężenia z odbiornika

settings-radio-how-finely-amplifier-s-curve = Jak dokładnie modelowana jest charakterystyka wzmacniacza. Więcej kroków lepiej oddaje ostrzejsze kolano i dłużej się wypełnia; 32 to rozsądny start.

settings-radio-how-fast-correction-follows-what = Jak szybko korekcja podąża za tym, co podaje sprzęgacz. Wolno jest dobrze — to uśrednianie charakterystyki wzmacniacza, która się nie zmienia, z toru sprzężenia, w którym jest szum.

settings-radio-hold = Zatrzymaj

settings-radio-stop-adapting-keep-correction-where = Przestań się dostosowywać i zostaw korekcję tam, gdzie jest — do pomiarów i dla operatora zadowolonego z tego, czego się nauczyła.

settings-radio-manual-ip-overrides-discovery-press = Ręczny IP ma pierwszeństwo przed wykrywaniem. Naciśnij „Zastosuj / połącz ponownie”, żeby przełączyć bez restartu.

settings-radio-open-collector-outputs-band = Wyjścia otwarty kolektor według pasma

settings-radio-one-control-word-per-band = Jedno słowo sterujące na pasmo, tak jak podaje dokumentacja Twojego sprzętu: bit 0 to wyjście 1, bit 6 to wyjście 7. RX jest ustawiane podczas odbioru na tym paśmie, a TX, gdy nadajnik jest kluczowany — daj im tę samą wartość dla filtra, a różne dla wszystkiego, co należy tylko do jednej strony przełączania (linia kluczowania wzmacniacza, obejście przedwzmacniacza odbiorczego). Pasma zostawione na 00 niczego nie ustawiają. Działa po Zastosuj / połącz ponownie.

settings-radio-alex-band-code = KOD PASMA ALEX

settings-radio-replace-table-what-preset-would = Zastąp tabelę tym, co ten preset wysyłałby na każdym paśmie, jako punkt wyjścia do edycji. Nic innego w konfiguracji się nie zmienia.

settings-radio-clear = WYCZYŚĆ

settings-radio-every-output-off-every-band = Każde wyjście wyłączone na każdym paśmie, czyli to, co robi „Brak”.

settings-radio-band = Pasmo

settings-radio-rx = RX

settings-radio-tx = TX

settings-radio-outputs-asserted = Ustawione wyjścia

settings-radio-other = Inne

settings-radio-everywhere-outside-amateur-bands-short = Wszędzie poza pasmami amatorskimi — nasłuch krótkofalowy i wszystko, na czym ląduje częstotliwość transwertera, a czego nie obejmuje żadne pasmo.

settings-radio-dongle = Dongle

settings-radio-rescan = Wyszukaj ponownie

settings-radio-re-list-usb-bus-no = Wylistuj ponownie magistralę USB. Żadne urządzenie nie jest otwierane, więc można to nacisnąć podczas odbioru.

settings-radio-no-dongles-press-rescan = brak dongli — naciśnij Wyszukaj ponownie

settings-radio-first-one-found = — pierwszy znaleziony —

settings-radio-rtl2832u-s-resampler-reaches-225 = Resampler RTL2832U obejmuje 225–300 kHz i 900 kHz–3,2 MHz, nic pomiędzy. Działa po Zastosuj.

settings-radio-often-drops-samples = {"  "}(często gubi próbki)

settings-radio-agc = AGC

settings-radio-manual-setting-measurement-weak-signal = Ręczne to ustawienie do pomiarów i cyfrowych trybów słabych sygnałów. Tuner i demodulator mają niezależne pętle automatyczne.

settings-radio-tuner-gain = Wzmocnienie tunera

settings-radio-applies-immediately-no-reconnect-tuner = Działa od razu — bez ponownego łączenia. Tuner ma 29 dyskretnych kroków, więc wartość jest dociągana do najbliższego, jaki potrafi dać. Ignorowane, gdy działa AGC tunera.

settings-radio-crystal-error-parts-per-million = Błąd kwarcu w częściach na milion. Uruchom z RUST_LOG=sdroxide_rtlsdr=debug, a log po około 20 sekundach wypisze zmierzony błąd zegara — tę liczbę wpisz. Działa od razu.

settings-radio-hf-reception = Odbiór KF

settings-radio-tuner-itself-starts-24-mhz =
    Sam tuner zaczyna się od 24 MHz. RTL-SDR Blog V4 sprzętowo konwertuje w górę poniżej tego; inne dongle sięgają KF tylko przez bezpośrednie próbkowanie ADC, przez port HF w V3. Automatycznie oddaje wszystko poniżej 24 MHz do ADC, a wszystko powyżej do tunera.

    Bezpośrednie próbkowanie obejmuje każde pasmo KF, także 17 m i 15 m — przychodzą w drugiej strefie Nyquista ADC, w prawidłowej orientacji. Nic jednak nie filtruje wejścia ADC, więc razem z nimi przychodzi to, co jest na 28,8 MHz minus częstotliwość: 10,7 MHz pod 17 m, 7,726 MHz pod 15 m.

    Przełączanie trybów na chwilę przerywa strumień.

settings-radio-removes-dongle-s-own-dc =
    Usuwa własny prążek DC dongla ze środka zakresu i lustrzane odbicie, które każdy sygnał zostawia względem niego, mierząc nierównowagę w samych próbkach — bez kalibracji, działa od razu. Tuner nie ma trybu strojenia z przesunięciem, więc to jedyny sposób na oczyszczenie środka.

    Nośna AM dostrojona dokładnie na częstotliwość też jest na DC, więc znika razem z prążkiem: wystrój się kiloherc obok albo to wyłącz.

settings-radio-remove-centre-spike-mirror-image = Usuń prążek środkowy i lustrzane odbicie

settings-radio-bias-tee = Bias tee

settings-radio-feed-4-5-v-dc = Podawaj ~4,5 V DC przez kabel

settings-radio-bias-tee-never-connect-transceiver = Bias tee jest WŁĄCZONE. Nigdy nie podłączaj transceivera, uziemionej anteny ani przedwzmacniacza zasilanego z innego źródła, gdy to jest włączone — napięcie idzie prosto w kabel.

settings-radio-receive-only-dongle-sample-rate = Tylko odbiór. Dongle i częstotliwość próbkowania działają po Zastosuj; wszystko inne działa od razu przy zmianie.

settings-radio-server-address = Adres serwera

settings-radio-where-rtl-tcp-listening-address =
    Gdzie nasłuchuje rtl_tcp: adres albo adres i port. Domyślny port to 1234, czyli domyślny port rtl_tcp.

    Po drugiej stronie uruchom go jako `rtl_tcp -a 0.0.0.0` — przypięty do 127.0.0.1, co robi bez -a, przyjmuje połączenia tylko z tego samego komputera.

    Działa po Zastosuj.

settings-radio-host-host-port-e-g = host albo host:port, np. raspberrypi.local:1234

settings-radio-requested-server-same-resampler-limits =
    Żądane od serwera, z tymi samymi ograniczeniami resamplera co lokalny dongle — po drugiej stronie jest ten sam krzem.

    Liczba obok każdej szybkości to jej koszt na łączu: próbki są wysyłane bez kompresji, a szybkość, której sieć nie udźwignie, sprawia, że rtl_tcp zrywa połączenie, zamiast obniżyć jakość. Działa po Zastosuj.

settings-radio-wired-link = {"  "}(łącze kablowe)

settings-radio-runs-server-s-dongle-manual = Działa na dongle serwera. Ręczne to ustawienie do pomiarów i cyfrowych trybów słabych sygnałów.

settings-radio-applies-immediately-no-reconnect-sent = Działa od razu — bez ponownego łączenia. Wysyłane w dziesiątych częściach dB i dociągane przez serwer do kroku, jaki ma jego tuner; protokół nie ma odpowiedzi, więc tego, na czym się zatrzymał, nie da się odczytać, a suwak nadal pokazuje to, o co poproszono. Ignorowane, gdy działa AGC tunera.

settings-radio-crystal-error-server-s-dongle =
    Błąd kwarcu dongla *serwera*, w częściach na milion — cecha tamtego sprzętu, więc ustawia się go tutaj, a nie przy donglach tego komputera. Działa od razu.

    Zmierzony błąd zegara, który wypisuje interfejs USB, nie jest tu dostępny: przez sieć ten pomiar widzi buforowanie, a nie kwarc, i myli się o tysiące ppm. Skalibruj dongle raz przez USB i przenieś liczbę albo dostrój stację radiofoniczną o znanej częstotliwości i koryguj, aż stanie na częstotliwości.

settings-radio-tuner-starts-24-mhz-below =
    Tuner zaczyna się od 24 MHz; poniżej tego druga strona potrzebuje pomocy. Blog V4 sam konwertuje w górę, a Automatycznie zostawia go w spokoju — bo nic innego nie może zrobić, skoro protokół podaje tylko układ tunera, a V4 przez sieć nie różni się od zwykłego R828D.

    W V3 albo innym dongle Automatycznie przełącza serwer na bezpośrednie próbkowanie poniżej własnej granicy tunera 24 MHz — co obejmuje każde pasmo KF, a 17 m i 15 m przychodzą w drugiej strefie Nyquista ADC z nałożonym 28,8 MHz minus częstotliwość. Wybierz jawnie Bezpośrednie próbkowanie dla zwykłego R828D, który nic nie słyszy na KF. Przełączanie na chwilę przerywa strumień.

settings-radio-removes-dongle-s-dc-spike =
    Usuwa tutaj prążek DC i lustrzane odbicie dongla, z próbek, gdy przychodzą — to artefakty sprzętu, więc wędrują przez sieć razem z resztą. Działa od razu.

    Nośna AM dostrojona dokładnie na częstotliwość też jest na DC, więc znika razem z prążkiem: wystrój się kiloherc obok albo to wyłącz.

settings-radio-powers-preamp-far-end-s = Zasila przedwzmacniacz z dongla po drugiej stronie. Starsze serwery nie obsługują tego polecenia i po cichu je ignorują — protokół nie ma jak odmówić — więc bias tee, które się nie włącza, niekoniecznie jest winą tej strony.

settings-radio-feed-4-5-v-dc-2 = Podawaj ~4,5 V DC przez zdalny kabel

settings-radio-bias-tee-hardware-somewhere-else = Bias tee jest WŁĄCZONE, na sprzęcie, który jest gdzie indziej. Tego, co jest na drugim końcu kabla — transceivera, uziemionej anteny, już zasilanego przedwzmacniacza — nie masz przed sobą, żeby sprawdzić.

settings-radio-sdrplay-server-rsp-tcp = Serwer SDRplay (rsp_tcp)

settings-radio-sdrplay-server-greets-exactly-like = Serwer SDRplay przedstawia się dokładnie jak dongle, więc te pola są pokazywane zawsze, a nie dopiero po wykryciu. Przy zwykłym serwerze rtl_tcp są po prostu ignorowane — protokół nie ma odpowiedzi i odrzuca polecenia, których nie zna. Karta Urządzenie nazywa serwer rsp_tcp, gdy się przedstawi.

settings-radio-input = Wejście A

settings-radio-input-b = Wejście B

settings-radio-hi-z = Hi-Z

settings-radio-lna-state = Stan LNA

settings-radio-step-index-not-db-figure = Numer kroku, nie wartość w dB: ile wart jest każdy krok, zależy od modelu RSP i pasma. 0 to największe wzmocnienie.

settings-radio-if-gain-reduction = Redukcja wzmocnienia IF

settings-radio-reduction-so-more-less-signal = To redukcja, więc więcej to mniej sygnału. Działa tylko przy wyłączonym AGC RSP.

settings-radio-enable = Włącz

settings-radio-level-rsp-s-agc-aims = Poziom, który stara się utrzymać AGC RSP.

settings-radio-notches = Filtry wycinające

settings-radio-am = AM

settings-radio-fm = FM

settings-radio-dab = DAB

settings-radio-rf = RF

settings-radio-reference-out = Wyjście odniesienia

settings-radio-t-24-mhz-clock-out = Wyjście zegara 24 MHz

settings-radio-rsp2-rspduo-only = Tylko RSP2 i RSPduo.

settings-radio-receive-only-address-sample-rate = Tylko odbiór. Adres i częstotliwość próbkowania działają po Zastosuj; wszystko inne działa od razu przy zmianie. Zerwane połączenie jest samo ponawiane, więc zrestartowany serwer wraca bez ruszania czegokolwiek tutaj.

settings-radio-where-spyserver-listening-address-address =
    Gdzie nasłuchuje spyserver: adres albo adres i port. Domyślny port to 5555, czyli domyślny port spyservera.

    Po drugiej stronie sprawdź, czy jego plik konfiguracyjny przypina adres osiągalny z innych komputerów — przypięty do 127.0.0.1 przyjmuje połączenia tylko z tego samego komputera.

    Działa po Zastosuj.

settings-radio-host-host-port-e-g-2 = host albo host:port, np. raspberrypi.local:5555

settings-radio-i-q-bandwidth = Szerokość I/Q

settings-radio-how-wide-slice-band-arrives =
    Jak szeroki wycinek pasma przychodzi jako I/Q — a więc ile łącza to zużywa. To okno *demodulowane*: podąża za częstotliwością, a wszystko szersze to FFT serwera na pasku nad panadapterem.

    Automatycznie celuje w około 96 kHz, co mieści każdy tryb tutaj, łącznie z szerokim FM, i nadal przechodzi przez łącze komórkowe w górę. Działa po Zastosuj.

settings-radio-which-stage-server-s-own =
    O który stopień własnej drabiny szybkości serwera prosić. Każdy odbiornik ma inną drabinę — to jego maksymalna szybkość dzielona przez dwa stopień po stopniu — więc zapisywany jest stopień, a nie wartość w hercach, i to samo ustawienie nadal ma sensowne znaczenie przy innym serwerze.

    Automatycznie celuje w około 1 Msps. Naciśnij Sprawdź połączenie, żeby zobaczyć, ile wynoszą stopnie na tym serwerze. Działa po Zastosuj.

settings-radio-automatic = Automatycznie

settings-radio-sample-format = Format próbek

settings-radio-bits-per-component-wire-so =
    Bity na składową na łączu, a więc ile to kosztuje: 16 bitów to dwa razy więcej niż 8, a 32-bitowy float cztery razy więcej, bez większej ilości informacji niż miał ADC odbiornika.

    8 bitów to to, co sprawia, że zdalny odbiornik działa przez domowe łącze w górę, i jest właściwe prawie do wszystkiego. Serwer może to nadpisać — niektóre są skonfigurowane na wymuszanie jednego formatu — i mówi o tym w logu. Działa po Zastosuj.

settings-radio-gain = Wzmocnienie

settings-radio-server-s-gain-stage-index =
    Stopień wzmocnienia serwera, jako numer — nie liczba decybeli. Co znaczy każdy numer, zależy od odbiornika po drugiej stronie i zmienia się z pasmem, a protokół nigdy tego nie mówi, więc nic tutaj nie zamieni tego na dB bez wymyślania wartości.

    Prawdziwy zakres należy do serwera i jest znany dopiero po połączeniu; numer poza nim jest przycinany. Działa od razu — bez ponownego łączenia.

settings-radio-index = numer{" "}

settings-radio-digital-gain = Wzmocnienie cyfrowe

settings-radio-how-far-server-scales-samples =
    O ile serwer skaluje swoje próbki w górę przed kwantyzacją na łącze. Automatycznie obserwuje, co naprawdę przychodzi, i trzyma szczyt na połowie pełnej skali, co jako jedyne może być dobre zarówno na martwym, jak i zatłoczonym paśmie — dzieli je trzydzieści decybeli i żadna stała wartość nie obsłuży obu.

    Ma znaczenie tylko przy 8 bitach, gdzie sygnał dużo poniżej pełnej skali traci młodsze bity w kwantyzatorze, a sygnał powyżej jest płasko obcinany. Szersze formaty mają zapas i dostają wartość, którą liczy każdy inny klient, z numeru wzmocnienia i stopnia decymacji. Działa od razu.

settings-radio-full-band-strip = Pasek całego pasma

settings-radio-server-s-own-fft-whole =
    Własne FFT serwera z całego pasma, rysowane na pasku nad panadapterem. W tym interfejsie to jedyny widok pasma — sam panadapter jest tylko tak szeroki, jak odbierane I/Q.

    Wyłączenie zostawia odbiornik bez możliwości zobaczenia czegokolwiek, na co nie jest już wystrojony. Działa od razu, z krótką przerwą w dźwięku, gdy serwer zmienia to, co wysyła.

settings-radio-ask-server-low-rate-fft =
    Proś serwer, oprócz I/Q, o FFT całego pasma o niskiej częstotliwości i rysuj je na pasku nad panadapterem.

    Kosztuje prawie nic — kilka kilobajtów na ramkę, kilkanaście razy na sekundę — i pokazuje cały odbiornik, a nie tylko demodulowany wycinek. Warto wyłączyć tylko na łączu, gdzie liczy się każdy bajt. Działa od razu, z krótką przerwą w dźwięku.

settings-radio-show = Pokazuj

settings-radio-whole-band = całe pasmo

settings-radio-how-much-receiver-strip-covers = Ile odbiornika obejmuje pasek. Całe pasmo to najszerszy możliwy widok; zawężenie kładzie tę samą liczbę binów na mniejszy wycinek widma, czyli dokładniej na mniejszym odcinku.

settings-radio-strip-db-window = Okno dB paska

settings-radio-server-quantises-fft-into-window =
    Serwer kwantyzuje swoje FFT do tego okna przed wysłaniem, jeden bajt na bin — więc to decyduje, jak dokładnie mierzony jest pasek, a nie tylko jak jest rysowany. Podłoga i sufit, z jakimi pasek jest *wyświetlany*, pochodzą z automatycznego poziomowania silnika i to osobna rzecz.

    Domyślne 150 dB to cały zakres protokołu i nie wymaga uwagi. Zawężenie wokół poziomu szumów daje lepszą rozdzielczość w odbiorniku, którego sygnały leżą w małej części skali. Działa od razu.

settings-radio-top = góra{" "}

settings-radio-range-2 = zakres{" "}

settings-radio-i-q-correction = Korekcja I/Q

settings-radio-remove-dc-spike-mirror-image = Usuwa prążek DC i lustrzane odbicie w DSP, po tej stronie. Czy odbiornik po drugiej stronie tego potrzebuje, zależy od tego, czym jest — Airspy HF+ nie, RTL-SDR tak — a protokół nie mówi, z czym rozmawia. Działa od razu.

settings-radio-enabled = Włączone

settings-radio-test-connection = Sprawdź połączenie

settings-radio-connect-read-what-server-says = Połącz się, odczytaj, co serwer mówi o swoim odbiorniku, i rozłącz — bez uruchamiania strumienia, więc można to nacisnąć przy serwerze, którego używa ktoś inny.

settings-radio-receive-only-panadapter-narrow-i = Tylko odbiór. Panadapter to wąskie okno I/Q, które podąża za częstotliwością; widok pasma to FFT serwera na pasku nad nim. Naciśnij „Zastosuj / połącz ponownie”, żeby przełączyć bez restartu.

settings-radio-receive-only-wideband-i-q = Tylko odbiór. Szerokopasmowe I/Q, tak jak w każdym lokalnym SDR. Naciśnij „Zastosuj / połącz ponownie”, żeby przełączyć bez restartu.

settings-radio-receiver-address = Adres odbiornika

settings-radio-where-receiver-serves-web-page =
    Gdzie odbiornik udostępnia swoją stronę: adres albo adres i port. Domyślny port to 8073, czyli port KiwiSDR.

    Uwaga: odbiornik osiągany przez proxy projektu (cośtam.proxy.kiwisdr.com — prawie połowa publicznych) odpowiada zamiast tego na porcie 80, więc podaj go jawnie. Wybór odbiornika z „Publiczne SDR” wypełnia to poprawnie.

    Działa po Zastosuj.

settings-radio-host-host-port-e-g-3 = host albo host:port, np. kiwi.example.org:8073

settings-radio-password = Hasło

settings-radio-receiver-s-user-password-where =
    Hasło *użytkownika* odbiornika, jeśli operator je ustawił. Puste w prawie każdym publicznym odbiorniku. Nie hasło administratora.

    Działa po Zastosuj.

settings-radio-announce = Przedstawiaj się jako

settings-radio-name-connection-shows-up-under =
    Nazwa, pod którą widać to połączenie, widoczna dla właściciela odbiornika i wszystkich innych słuchających.

    Puste to znak Twojej stacji, zgodnie z konwencją sieci — niektórzy operatorzy blokują klientów, którzy się nie przedstawiają. Działa po Zastosuj.

settings-radio-blank-station-callsign = puste = znak stacji

settings-radio-band-view = Widok pasma

settings-radio-ask-receiver-own-waterfall-well =
    Proś odbiornik, oprócz I/Q, o jego własny wodospad i rysuj go na pasku nad panadapterem.

    Warto: I/Q ma tylko około 12 kHz szerokości, więc bez tego nie ma po czym stroić. To drugie połączenie, niosące około 20 kB/s przy pełnej szybkości, wobec 44 kB/s dla I/Q.

    Działa po Zastosuj.

settings-radio-show-receiver-s-0-30 = pokazuj wodospad odbiornika 0-30 MHz

settings-radio-band-view-speed = Szybkość widoku pasma

settings-radio-how-often-receiver-sends-waterfall =
    Jak często odbiornik wysyła wiersz wodospadu, od 1 (najwolniej) do 4. Jedyne ustawienie tutaj, które zmienia koszt łącza w trakcie pracy, więc zmniejsz je na łączu z limitem danych.

    Działa od razu.

settings-radio-band-view-span = Zakres widoku pasma

settings-radio-how-much-band-receiver-s =
    Ile pasma obejmuje wodospad odbiornika. Pełne 0-30 MHz z lewej strony suwaka, o połowę mniej z każdym krokiem w prawo.

    Wodospad ma zawsze 1024 biny, niezależnie od szerokości okna, więc to tak naprawdę regulacja rozdzielczości: całe pasmo to 29 kHz na bin, czyli raczej *mapa* pasma niż obraz czegokolwiek, a kilkaset kiloherców pokazuje pojedyncze stacje w paśmie radiofonicznym. Po powiększeniu okno podąża za Twoją częstotliwością.

    Całe pasmo jest domyślne i to dzięki niemu można stroić po pasku; panadapter pod nim to ~12 kHz I/Q. Działa od razu.

settings-radio-receiver-agc = AGC odbiornika

settings-radio-receiver-s-agc-which-far =
    AGC *odbiornika*, które jest po drugiej stronie łącza i przed I/Q — więc działa, zanim cokolwiek zrobi sdroxide.

    Domyślnie włączone, w odróżnieniu od każdego lokalnego SDR tutaj, bo zmierzona alternatywa była gorsza: na działającym odbiorniku ręczne wzmocnienie nie było monotoniczne w swoim zakresie, a jego góra obcinała I/Q na pełnej skali, podczas gdy AGC trzymało około -24 dBFS z 7 dB zapasu.

    Oznacza to, że amplituda próbek nie jest poziomem sygnału, dlatego S-metr jest odczytywany z wartości samego odbiornika. Działa od razu.

settings-radio-let-receiver-ride-own-gain = niech odbiornik sam reguluje wzmocnienie

settings-radio-manual-gain = Wzmocnienie ręczne

settings-radio-fixed-gain-when-receiver-s = Stałe wzmocnienie, gdy AGC odbiornika jest wyłączone, na jego własnej skali 0-90. To nie decybele czegokolwiek określonego — protokół nazywa to manGain i nic więcej nie mówi, a zmierzono, że nie jest monotoniczne, więc traktuj to jak pokrętło do znalezienia dobrego miejsca, a nie kalibrację. Działa od razu.

settings-radio-read-receiver-s-status-page = Odczytaj stronę stanu odbiornika: czym jest, co obejmuje, ile ma wolnych kanałów i czy operator pozwala na połączenia z aplikacji innych niż przeglądarka. Nie zajmuje żadnego z jego kanałów.

settings-radio-host-port-e-g-127 = host:port, np. 127.0.0.1:50001

settings-radio-iq-sample-rate = Częstotliwość próbkowania IQ

settings-radio-receiver = Odbiornik

settings-radio-rig-two-receivers-sunsdr2dx-can = Radio z dwoma odbiornikami (SunSDR2DX) może obsługiwać dwie karty radiów jednym połączeniem — uruchom to radio na RX1, a inne na RX2. Nadajnik należy do radia na RX1.

settings-radio-stream-delay = Opóźnienie strumienia

settings-radio-how-long-rig-s-iq = Ile czasu IQ radia potrzebuje, żeby dotrzeć z nowego środka po tym, jak sdroxide go przesunie. To własny potok DSP radia, a nie sieć — serwer na tym komputerze też go ma — a gdy panadapter jest przeciągany przy pełnym pomniejszeniu, pomyłka o tyle przesuwa najnowsze wiersze wodospadu względem historii o błąd razy szybkość przeciągania. Za dużo przesuwa je dokładnie tak samo jak za mało, tylko w drugą stronę. Zmierz to poleceniem `cargo run --release -p sdroxide-tci --example retune_latency`; wartość domyślna to SunSDR2DX na ExpertSDR3 przy 192 kHz.

settings-radio-wideband-iq-receive-audio-transmit = Odbiór szerokopasmowego IQ, nadawanie dźwiękiem. Naciśnij „Zastosuj / połącz ponownie”, żeby przełączyć bez restartu.

settings-radio-radio-address = Adres radia

settings-radio-address-shown-radio-under-set = Adres pokazywany w radiu w SET > Network. Network Control musi tam być włączone, a radio musi mieć ustawioną sieciową nazwę użytkownika i hasło.

settings-radio-host-ip-e-g-192 = host albo IP, np. 192.168.1.50

settings-radio-control-port = Port sterowania

settings-radio-t-50001-unless-has-been-changed = 50001, chyba że zmieniono go w radiu.

settings-radio-network-user = Użytkownik sieciowy

settings-radio-stored-clear-radio-json-protocol = Zapisane jawnym tekstem w radio.json. Protokół zaciemnia je odwracalnie na łączu, więc nic tutaj nie uczyniłoby go tajnym.

settings-radio-receive = Odbieraj z

settings-radio-audio-sample-rate = Częstotliwość próbkowania dźwięku

settings-radio-t-12-khz-if-needs-48000 = P.cz. 12 kHz wymaga strumienia 48000 Hz — przy tej szybkości używany jest zamiast tego zdemodulowany dźwięk radia.

settings-radio-if-spectrum = Widmo p.cz.

settings-radio-which-way-round-radio-s = W którą stronę biegnie p.cz. 12 kHz radia. „Automatycznie” używa tego, co wiadomo o modelu — odbita w IC-7760, normalna w każdym innym Icomie. Ustaw ręcznie, jeśli SSB wychodzi na złej wstędze: objaw to konieczność wybrania USB tam, gdzie pasmo pracuje na LSB, przy czym wyświetlacz trybu w radiu przez cały czas zgadza się z sdroxide.

settings-radio-normal = Normalne

settings-radio-mirrored = Odbite

settings-radio-displayed-bandwidth = Wyświetlana szerokość

settings-radio-width-audio-band-panadapter-cat = Szerokość panadaptera pasma dźwięku, jak dla radia CAT. Używana w trybach cyfrowych i tam, gdzie skop radia jest wyłączony; w przeciwnym razie panadapterem jest skop, a jego szerokość ustawia Zakres skopu.

settings-radio-how-cw-panel-s-keyer-2 = Jak nadaje klucz panelu CW. „Klucz radia” przełącza radio na CW i przekazuje mu tekst do nadania jego własnym kluczem (CI-V 0x17). „Karta dźwiękowa” wysyła zamiast tego kluczowany sidetone przez LAN jako dźwięk (MCW), ton na częstotliwość + wysokość tonu — a ponieważ radio w CW ignorowałoby swoje wejście modulatora, wybór CW zostawia wtedy radio na zwykłym USB, tym samym trybie co tryby cyfrowe.

settings-radio-how-much-audio-radio-holds = Ile dźwięku radio trzyma przed modulacją. Więcej przetrwa gorszą sieć, kosztem opóźnienia nadawania.

settings-radio-streams-radio-s-own-475 = Przesyła własny 475-binowy przemiatany obraz radia. Na AF to jest panadapter — dźwięk wysyłany przez radio to to, co przeszło przez jego filtr, a nie obraz pasma — a na p.cz. 12 kHz to wodospad całego pasma nad nim. Tak czy inaczej to obraz radia, a nie DSP sdroxide: nie ma I/Q, z którego można by go policzyć.

settings-radio-how-wide-sweep-only-wide = Jak szeroko przemiatać. To jedyny szeroki widok, jaki ma Icom, a radio trzyma ten zakres, który ostatnio wybrano na jego ekranie — często kilka kHz, dlatego pasek może wyjść nie szerszy niż panadapter pod nim. Ustawienie zakresu tutaj przełącza też skop w tryb środkowy, więc podąża za częstotliwością. Zmienia to również wyświetlacz samego radia; „Jak w radiu” zostawia go w spokoju.

settings-radio-switch-modulation-input-lan = Przełącz wejście modulacji na LAN

settings-radio-transmit-audio-only-heard-when = Dźwięk nadawania jest słyszalny tylko wtedy, gdy wejście MOD radia jest ustawione na LAN. sdroxide może to zapisać w modelu, którego numerację menu zna; w każdym innym mówi o tym i zostawia menu w spokoju. To pożyczka: to, co radio miało tam ustawione, jest najpierw odczytywane i przywracane po zakończeniu sesji, więc radio używane potem samodzielnie nadal słyszy swój mikrofon.

settings-radio-copy-diagnostic-report = Kopiuj raport diagnostyczny

settings-radio-control-audio-radio-s-own = Sterowanie, dźwięk i własny skop radia przez jedno połączenie sieciowe — bez kabla szeregowego i bez karty dźwiękowej. Naciśnij „Zastosuj / połącz ponownie”, żeby przełączyć bez restartu.

settings-radio-testing = Sprawdzanie…

settings-radio-was-only-check-press-apply = To było tylko sprawdzenie — naciśnij poniżej Zastosuj / połącz ponownie, żeby zacząć używać tego radia.

settings-radio-radios = Radia

settings-radio-asks-network-iio-devices-also = Pyta sieć o urządzenia IIO i próbuje też bezpośrednio 192.168.2.1 — Pluto na końcu kabla USB często jest nieosiągalne przez multicast, choć adres działa.

settings-radio-no-radios-press-discover = brak radiów — naciśnij Wykryj

settings-radio-address = Adres

settings-radio-overrides-selection-above-usb-cable = Ma pierwszeństwo przed wyborem powyżej. Kabel USB przedstawia Pluto jako kartę sieciową, a nie port szeregowy, więc to jest adres IP, nawet gdy radio stoi na biurku.

settings-radio-pluto-revision-c-pluto-unlocked = Pluto+ albo Pluto w rewizji C odblokowane do 2R2T może obsługiwać dwie karty radiów z jednego urządzenia — to radio na RX1, a inne na RX2, każde na własnej antenie. Oba tory dzielą jeden oscylator, więc przestrojenie któregokolwiek radia przesuwa oba; RX2 daje drugą antenę na tym samym widmie (diversity), a nie drugie pasmo. Nadajnik należy do radia na RX1. Fabryczne Pluto 1R1T odmawia RX2 przy połączeniu.

settings-radio-width-spectrum-sdroxide-receives-ad9361 = Szerokość widma, które odbiera sdroxide. AD9361 sięga 61,44 Msps; sieciowe łącze USB nie, i do tego jest dopasowana ta lista. Najniższe szybkości wymagają konfiguracji filtrów wgranej do AD9361, czego sdroxide nie robi — fabryczne Pluto pracuje wtedy z około 2,084 Msps i mówi o tym przy połączeniu. Działa po Zastosuj.

settings-radio-more-than-usb-2-will = {"  "}(więcej, niż udźwignie USB 2)

settings-radio-stock-pluto-runs-2-084 = {"  "}(fabryczne Pluto pracuje z 2,084)

settings-radio-analog-filter = Filtr analogowy

settings-radio-ad9361-s-baseband-filter-leave = Filtr pasma podstawowego AD9361. Zostaw 0 dla automatycznego, który otwiera go do dziewięciu dziesiątych częstotliwości próbkowania — celowo szeroko, bo odbiornik stawia swój oscylator o ćwierć zakresu od częstotliwości, żeby trzymać sygnały z dala od prążka DC, a wąski filtr odciąłby dokładnie tę część, na którą je przeniósł. Działa po Zastosuj.

settings-radio-ad9361-has-four-modes-not = AD9361 ma cztery tryby, a nie przełącznik wł./wył. Wolny atak pasuje do SSB i CW; szybki atak do sygnałów impulsowych; ręczne to ustawienie do pomiarów i cyfrowych trybów słabych sygnałów. Działa od razu.

settings-radio-rx-gain = Wzmocnienie RX

settings-radio-applies-immediately-no-reconnect-ignored = Działa od razu — bez ponownego łączenia. Ignorowane, dopóki AGC nie jest ustawione na ręczne, co jest zachowaniem samego AD9361, a nie sdroxide.

settings-radio-tx-gain = Wzmocnienie TX

settings-radio-negative-because-ad9361-expresses-transmit = Ujemne, bo AD9361 wyraża poziom nadawania jako tłumienie: 0 dB to pełne wyjście. Działa od razu. Nadajnik jest ustawiany na najcichszy, zanim ta wartość zostanie zastosowana przy połączeniu, więc nic, co zostawił poprzedni program, nie może być aktywne.

settings-radio-reference-error-parts-per-million = Błąd wzorca w częściach na milion. Uruchom z RUST_LOG=sdroxide_pluto=debug, a log po około 20 sekundach wypisze zmierzony błąd zegara — tę liczbę wpisz. Stosowany przez sdroxide, a nie zapisywany do trwałej korekty samego radia. Działa od razu.

settings-radio-full-duplex = Pełny dupleks

settings-radio-keep-receiving-while-transmitting = Odbieraj także podczas nadawania

settings-radio-leave-off-pluto-reached-over =
    Zostaw wyłączone dla Pluto podłączonego kablem USB. To łącze nie przeniesie megapróbki na sekundę w obu kierunkach naraz, a nadawanie, któremu brakuje danych w buforze nadawania, wychodzi poszatkowane — więc domyślnie odbiór zatrzymuje się na czas nadawania.

    Włącz dla płytki na prawdziwym Ethernecie (LibreSDR, Pluto na adapterze gigabitowym), gdzie jest miejsce na oba: słyszysz wtedy odbiornik przez własne nadawanie, tak jak stacja QO-100 słucha swojego downlinku.

    Nadawanie wymaga łącza o podwójnej częstotliwości próbkowania — 2,5 Msps to 10 MB/s w każdą stronę — więc zmniejsz szybkość, jeśli log zacznie mówić, że łącze nie nadąża. Panadapter nadal pokazuje nadawany sygnał podczas nadawania; to dźwięk dalej płynie.

    Działa po Zastosuj.

settings-radio-duplex = Dupleks

settings-radio-whether-ad9361-runs-both-directions =
    Czy AD9361 pracuje w obu kierunkach naraz (FDD, tak startuje Pluto i w tym sdroxide zawsze je zostawiał), czy w jednym naraz (TDD).

    Zostaw FDD, chyba że chcesz pinów PTT poniżej — to TDD je kluczuje i wyklucza Pełny dupleks powyżej. Działa po Zastosuj.

settings-radio-ptt-pins = Piny PTT

settings-radio-pluto-s-four-gpo-test =
    Cztery punkty testowe GPO w Pluto mogą same kluczować zewnętrzny wzmacniacz mocy, LNA albo przełącznik nadawanie-odbiór. Wybierz parę, a jeden pin jest w stanie wysokim przez cały czas odbioru, drugi przez cały czas nadawania — bez oprogramowania w pętli i bez linii PTT do podłączania.

    To przełącza radio w TDD niezależnie od wiersza Dupleks, bo piny podążają za liniami zezwolenia AD9361, a w FDD obie są aktywne przez całą sesję. Pełny dupleks wyłącza się razem z tym, więc zostaw oba na domyślnych, jeśli pracujesz przez satelity i musisz słyszeć własny downlink.

    Notatka Analog Devices umieszcza zewnętrzny LNA na GPO0/GPO1, więc użyj GPO2/GPO3, jeśli Twoja płytka jest tak podłączona. Piny mają około 1,3 V przy kilku miliamperach: steruj nimi tranzystorem albo optoizolatorem, nigdy cewką przekaźnika.

    Działa po Zastosuj.

settings-radio-buffer-size = Rozmiar bufora

settings-radio-how-much-device-holds-before =
    Ile urządzenie trzyma przed każdym transferem, w próbkach zespolonych. Domyślne 32768 to około 16 ms przy 2 Msps: na tyle długo, żeby obieg na transfer nie był wąskim gardłem, i na tyle krótko, żeby przestrojenie nie było widocznie spóźnione.

    Zmniejsz o połowę, jeśli log zgłasza wymianę gniazda odbioru. Słabe łącze — zwykle Pluto przez kabel USB przy wysokiej częstotliwości próbkowania — zawiesza się w połowie transferu, a mniejszy transfer rzadziej zostaje przyłapany w locie i szybciej się potem nadrabia. Zwiększ, żeby zamienić opóźnienie przestrojenia na mniej obiegów.

    Działa po Zastosuj.

settings-radio-samples = {" "}próbek

settings-radio-rx-tx-port = Port RX / TX

settings-radio-ad9361-s-rf-port-select = rf_port_select AD9361. Fabryczne Pluto ma podłączony po jednym, więc zostaw puste, chyba że masz płytkę, która tak nie ma. Działa po Zastosuj.

settings-radio-opens-radio-reads-what-says = Otwiera radio, odczytuje, co mówi o sobie, i podaje zakres strojenia tej konkretnej płytki. Nie uruchamia strumienia.

settings-radio-wideband-iq-receive-transmit-half = Odbiór i nadawanie szerokopasmowego IQ. Półdupleks — odbiór zatrzymuje się na czas nadawania, bo sieciowe łącze USB nie przeniesie obu naraz. Nie wymaga SoapySDR ani libiio.

settings-radio-flexradio-announces-itself-local-network = FlexRadio ogłasza się w sieci lokalnej mniej więcej raz na sekundę. Radio osiągane przez router albo VPN nigdy się do Ciebie nie rozgłasza — wpisz zamiast tego jego adres poniżej.

settings-radio-another-gui-client-has-radio = Inny klient GUI ma to radio, a multiFLEX jest wyłączony. Rozłącz tamtego klienta albo włącz multiFLEX w radiu.

settings-radio-overrides-selection-above-use-radio = Ma pierwszeństwo przed wyborem powyżej. Użyj dla radia w innej podsieci, za VPN-em albo na niestandardowym porcie.

settings-radio-width-spectrum-sdroxide-receives-192 = Szerokość widma, które odbiera sdroxide. 192 kHz to maksimum radia dla strumienia DAX IQ, a więc najszerszy zakres, jaki ten interfejs może pokazać.

settings-radio-t-192-khz-widest-dax-iq = 192 kHz to najszerszy strumień DAX IQ, jaki wyśle FLEX, a radio wiąże zakres panadaptera z nim — więc to cały zakres i żadne ustawienie tutaj go nie poszerzy.

settings-radio-dax-iq-channel = Kanał DAX IQ

settings-radio-radio-has-four-change-only = Radio ma cztery. Zmień tylko wtedy, gdy coś innego w sieci już używa kanału 1 — radio odmawia podwójnego użycia kanału.

settings-radio-station-name = Nazwa stacji

settings-radio-shown-against-session-radio-s = Pokazywana przy tej sesji na liście klientów radia. Radio też pamięta klienta po niej, więc zmiana nazwy sprawia, że radio traktuje sdroxide jako nowego.

settings-radio-gui-client-id = ID klienta GUI

settings-radio-identity-radio-restores-session-s = Tożsamość, do której radio przywraca wycinki i panadaptery tej sesji. Pusta jest wyprowadzana z nazwy stacji — stabilna, ale taka sama w każdym sdroxide z domyślną nazwą, a radio rozstrzyga duplikat, wyrzucając wcześniejszego klienta. sdroxide wychwytuje to na łączu i przechodzi na tożsamość jednej sesji, co kosztuje przywracanie; wpisz tu własny UUID, żeby je zachować.

settings-radio-optional-e-g-uuid-your = opcjonalnie, np. własny UUID

settings-radio-mirror-radio-s-i-q =
    Odbija I/Q radia względem środka panadaptera. Domyślnie wyłączone, tak sprawdzono FLEX-6600.

    Spróbuj, jeśli dźwięk odbioru jest niezrozumiały i na USB, *i* na LSB, a nic się nie dekoduje, choć wodospad wygląda całkowicie przekonująco — tak wygląda odbity strumień, i to jedyna usterka bez innych objawów (issue #368). Jeśli to nie to, włączenie sprawi, że będzie to oczywiste, a nie subtelne. Działa po Zastosuj / połącz ponownie.

settings-radio-network-mtu = MTU sieci

settings-radio-largest-datagram-radio-may-send = Największy datagram, jaki może wysłać radio. 1450 to tyle, o ile prosi sam SmartSDR. Zmniejsz na ścieżce o mniejszym MTU — VPN albo tunel — gdzie fragmenty są odrzucane i widmo w ogóle nie przychodzi.

settings-radio-b = {" "}B

settings-radio-checks-radio-answers-without-registering = Sprawdza, czy radio odpowiada, bez rejestrowania się jako klient GUI — więc nie zakłóci już działającej sesji SmartSDR.

settings-radio-wideband-iq-receive-over-dax = Odbiór szerokopasmowego IQ przez DAX, nadawanie dźwiękiem modulowanym przez radio. Naciśnij „Zastosuj / połącz ponownie”, żeby przełączyć bez restartu.

settings-radio-not-yet-verified-against-real-2 = Jeszcze niesprawdzone na prawdziwym sprzęcie. Jeśli coś działa źle, wyślij raport diagnostyczny — zawiera każdą linię protokołu wymienioną z radiem.

settings-radio-devices-soapysdr-can-see = Urządzenia widziane przez SoapySDR

settings-radio-waiting-machine-radio-attached-where = Czekam na komputer, do którego podłączone jest radio, gdzie zainstalowane są moduły. Które urządzenie otwiera, ustala `device_args` w config.toml tamtego komputera albo jego --device.

settings-radio-ask-every-installed-soapysdr-module = Poproś każdy zainstalowany moduł SoapySDR o skanowanie. Nic nie jest otwierane, więc można to zrobić podczas odbioru — ale może chwilę potrwać.

settings-radio-not-enumerated-yet-press-rescan = Jeszcze nie wylistowano — naciśnij Wyszukaj ponownie.

settings-radio-no-soapysdr-devices-found-check = Nie znaleziono urządzeń SoapySDR. Sprawdź, czy moduł dla Twojego radia jest zainstalowany i czy masz dostęp do urządzenia.

settings-radio-not-radio = to nie radio

settings-radio-sound-card-listed-above-if = Karta dźwiękowa jest na liście powyżej, jakby była SDR. Przyjmuje każdą częstotliwość i ją ignoruje, więc otwarcie jej pokazuje wejście karty dźwiękowej zamiast pasma. sdroxide nie wybiera takich automatycznie — ale linia device_args, która ją wskazuje, nadal jest wykonywana.

settings-radio-which-one-opens-set-device = Które się otwiera, ustala --device albo device_args w config.toml; bez obu wygrywa pierwsze radio na liście.

settings-radio-no-device = brak urządzenia

settings-radio-rig-has-no-software-adjustable = To radio nie ma wzmocnień regulowanych programowo.

settings-radio-rx-gains = Wzmocnienia RX

settings-radio-tx-gains = Wzmocnienia TX

settings-radio-antennas = Anteny

settings-radio-remembered-next-start = Zapamiętane na następne uruchomienie.

settings-radio-these-controls-appear-once-soapysdr = Te regulacje pojawiają się, gdy urządzenie SoapySDR jest otwarte — należą do urządzenia i trzeba je odpytać.

settings-radio-stream = Strumień

settings-radio-follow-app-setting = Według ustawienia aplikacji

settings-radio-msps = albo w Msps

settings-radio-baseband-filter = Filtr pasma podstawowego

settings-radio-let-driver-choose = Niech wybierze sterownik

settings-radio-changing-either-reopens-radio = Zmiana któregokolwiek otwiera radio ponownie.

settings-radio-driver-publishes-no-settings-own = Ten sterownik nie udostępnia własnych ustawień.

settings-radio-applied-once-remembered-next-start = Stosowane od razu i zapamiętywane na następne uruchomienie.

settings-radio-no-rx-888-found-press = Nie znaleziono RX-888 — naciśnij Wyszukaj ponownie

settings-radio-adc-clock = Zegar ADC

settings-radio-t-129-6-msps-needs-superspeed = 129,6 Msps wymaga łącza SuperSpeed i szybkiego komputera; 64,8 to bezpieczna wartość domyślna. Zmiana automatycznie otwiera odbiornik ponownie, co chwilę trwa, ale nie wymaga restartu.

settings-radio-panadapter-width = Szerokość panadaptera

settings-radio-hf-only = {"  "}· tylko KF

settings-radio-usable-both-front-ends = Używalne na obu wejściach.

settings-radio-below-vhf-crossover-ordinary-width = Poniżej punktu przejścia na VHF to zwykła szerokość. Powyżej p.cz. 8 MHz tunera nie da się wyśrodkować w tak szerokim oknie, więc widmo na żywo leży z boku panadaptera, a obok nic nie ma.

settings-radio-dial-above-crossover-now-so = Częstotliwość jest teraz powyżej punktu przejścia, więc ta szerokość pokazuje 8 MHz tunera poza środkiem, z martwym widmem obok. Zwęź szerokość, żeby wypełnić panadapter.

settings-radio-vga-gain = Wzmocnienie VGA

settings-radio-ad8370-variable-gain-amplifier-ahead = Wzmacniacz o zmiennym wzmocnieniu AD8370 przed ADC.

settings-radio-attenuator = Tłumik

settings-radio-pe4304-step-attenuator-0-5 = Tłumik skokowy PE4304, w krokach 0,5 dB.

settings-radio-adc-range = Zakres ADC

settings-radio-wide-2-25-vp-p = Szeroki (2,25 Vp-p)

settings-radio-selects-adc-s-wider-input = Wybiera szerszy zakres wejściowy ADC: więcej zapasu na silne sygnały radiofoniczne, mniej poziomów dla słabych. Wyłączone wybiera czulszy zakres 1,5 Vp-p.

settings-radio-dither = Dither

settings-radio-adds-small-dither-signal-ahead = Dodaje mały sygnał dither przed ADC: kosztuje trochę poziomu szumów, daje zakres dynamiki wolny od produktów pasożytniczych.

settings-radio-randomiser = Randomizer

settings-radio-adc-scrambles-output-so-digital = ADC miesza swoje wyjście, żeby magistrala cyfrowa przestała promieniować do wejścia; sterownik to odmiesza. Zostaw włączone, chyba że debugujesz. Działa po ponownym połączeniu.

settings-radio-dc-hf-antenna-port = DC na porcie anteny KF

settings-radio-powers-active-antenna-preamp-down = Zasila antenę aktywną albo przedwzmacniacz przez kabel.

settings-radio-vhf-tuner-gain = Wzmocnienie tunera VHF

settings-radio-r828d-rf-gain-used-above = Wzmocnienie RF R828D, używane powyżej automatycznego punktu przejścia KF/VHF. 29 dyskretnych kroków; używany jest najbliższy.

settings-radio-auto = Auto

settings-radio-let-tuner-run-own-lna = Niech tuner sam prowadzi pętle LNA i miksera.

settings-radio-bias-tee-vhf = Bias tee (VHF)

settings-radio-dc-vhf-antenna-port = DC na porcie anteny VHF

settings-radio-clock-trim = Korekta zegara

settings-radio-corrects-reference-oscillator-applied-when = Koryguje oscylator wzorcowy. Stosowane po puszczeniu wartości — ponowne otwieranie przy każdym pikselu przeciągania restartowałoby odbiornik setki razy.

settings-radio-receive-only-below-adc-s = Tylko odbiór. Poniżej granicy Nyquista ADC antena jest próbkowana bezpośrednio, a przestrojenie jest natychmiastowe, bo nie ma sprzętowego konwertera w dół — cały strumień ADC jest przenoszony do pasma podstawowego na komputerze. Powyżej odbiornik automatycznie przełącza się na tuner R828D i gniazdo SMA VHF, więc obie anteny muszą być podłączone. VHF wymaga zegara ADC 32,4 Msps lub więcej, żeby zmieściła się p.cz. tunera, a przy zegarach poniżej 48 Msps między oboma zakresami jest luka, do której nic nie sięga. Każde ustawienie tutaj działa od razu — nie ma przycisku Zastosuj.

settings-radio-device = Urządzenie

settings-radio-no-devices-press-rescan = brak urządzeń — naciśnij Wyszukaj ponownie

settings-radio-six-rates-are-six-different =
    Sześć szybkości to sześć różnych obrazów FPGA, a nie rejestr — dlatego nic w protokole ELAD nie wybiera między nimi i dlatego znaczenie tego ustawienia zależy od modelu.

    FDM-S1 / FDM-S2: polecenie. Ich FPGA jest ładowane przez komputer przy każdym włączeniu, a sdroxide uruchamia własny program ładujący ELAD elad-firmware, żeby wgrać obraz tej szybkości. Bez zainstalowanego programu ładującego próbnik w ogóle nie wysyła próbek, a sdroxide mówi o tym na ekranie.

    FDM-DUO: nie polecenie. Radio samo ładuje swoje FPGA i przychodzi z szybkością, z jaką się włączyło albo jaką ostatnio zostawił FDM-SW2 (192 kHz w nowym), a to mówi tylko, jak strumień jest CZYTANY. Pomyłka sprawia po prostu, że panadapter ma złą szerokość, a każda częstotliwość w nim jest odpowiednio przeskalowana.

    Prawdziwa szybkość strumienia jest mierzona kilka sekund po starcie, a niezgodność jest zgłaszana na ekranie. Działa po Zastosuj.

settings-radio-fdm-s-fpga-image-loaded = FDM-S: wgrany obraz FPGA — FDM-DUO: jak czytany jest strumień

settings-radio-receiver-s-input-pad-one = Tłumik wejściowy odbiornika — jeden stopień, włączony lub wyłączony. Ta sama regulacja co suwak Wzmocnienia w głównym oknie.

settings-radio-pre-selection-filters = Filtry preselekcji

settings-radio-low-pass-bank-front-adc = Zestaw filtrów dolnoprzepustowych przed ADC. Ominięcie daje najszerszy widok i najgorsze zachowanie przy silnych sygnałach spoza pasma — nadajnik radiofoniczny kilka kilometrów dalej porozrzuca obrazy po całym paśmie. Zostaw włączone, chyba że celowo słuchasz poza filtrowanym zakresem.

settings-radio-filters-circuit = Filtry w torze

settings-radio-rig-control-fdm-duo-only = Sterowanie radiem — tylko FDM-DUO

settings-radio-transceiver-s-cat-usb-port = Port CAT USB transceivera, to osobny kabel od kabla odbioru. Zostaw port nieustawiony w FDM-S1 lub FDM-S2, które go nie mają — i w FDM-DUO, którym wolisz sterować tylko kablem odbioru; da się go wtedy stroić i kluczować, ale nie można odczytać żadnego miernika.

settings-radio-port-set-radio-s-display = Gdy port jest ustawiony, wyświetlacz radia i ta częstotliwość to ta sama liczba w obu kierunkach: okno odbioru FDM-DUO jest zbudowane wokół jego VFO, więc strojenie tutaj przesuwa panel, a obrót gałki na panelu przesuwa odczyt tutaj. Panadapter na bieżąco wraca na środek na częstotliwości. Bez portu — albo bez takiego, na którym radio odpowiada — nie ma VFO do sterowania, a strojenie zostaje w oknie, które radio już wysyła.

settings-radio-none-usb-control-only = — brak (tylko sterowanie USB) —

settings-radio-must-match-menu-70-cat = Musi się zgadzać z menu 70 „CAT BAUD” w radiu, fabrycznie 38400. Radio ma te cztery szybkości i żadnych innych, a port otwarty na innej jest cichy w obie strony — radio ignoruje częstotliwość i odmawia kluczowania, bez słowa wyjaśnienia.

settings-radio-how-transmit-keyed-cat-sends = Jak kluczowane jest nadawanie. „CAT” wysyła własne polecenie TX radia i nie wymaga żadnych ustawień w radiu; RTS wymaga menu 54 „PTT” ustawionego na PTT+RTS.

settings-radio-where-radio-takes-transmit-audio-2 =
    Skąd radio bierze dźwięk do nadawania — polecenie TI radia, czyli menu 32 „TX IN” na panelu. Ustawiane przy otwarciu portu.

    „Dźwięk USB” to to, dzięki czemu działa tu nadawanie: FDM-DUO nadaje to, co sdroxide wkłada do jego karty dźwiękowej USB. Radio zostawione na „Mikrofon” nadaje zamiast tego pokój, a nic na ekranie o tym nie mówi.

settings-radio-which-two-sockets-back-receiver-2 =
    Na którym z dwóch gniazd z tyłu słucha odbiornik — polecenie AN radia, czyli menu 31 „ANTENNAS” na panelu i wskaźnik „ANT 1 2” na jego wyświetlaczu.

    „RTX” to jedna antena do obu rzeczy, na gnieździe typu M, które też przenosi nadawanie. „Tylko RX” przenosi odbiór na drugie gniazdo, a nadawanie zostawia na RTX — antena odbiorcza, ramka albo beverage, przy beamie nadal na nadajniku.

    Przenosi to cały odbiornik: panadapter, demodulatory i własny dźwięk radia pochodzą z wybranego tu gniazda.

    Działa od razu i jest odczytywane z radia przy otwarciu portu sterowania — to własne ustawienie radia, a nie jego kopia trzymana tutaj.

settings-radio-how-often-radio-asked-what-2 = Jak często radio jest pytane, co robi — o częstotliwość, tryb i mierniki. Przekręć gałkę VFO radia, a odczyt podąży w ciągu jednego odpytania. To też cały ruch sterujący, jaki generuje ta strona, więc zmniejsz to, jeśli dźwięk radia się rwie.

settings-radio-transmit-audio = Dźwięk nadawania

settings-radio-only-receiving-fdm-duo-has = Na prawdziwym sprzęcie sprawdzono dotąd tylko odbiór na FDM-DUO. Jeśli coś działa źle, dołącz raport diagnostyczny do zgłoszenia błędu.

settings-radio-cw-keyed-radio-s-own = CW kluczuje się kluczem albo manipulatorem radia: FDM-DUO nie ma polecenia przyjmującego tekst, więc panel CW nie może go kluczować.

settings-radio-press-apply-reopen-radio = Naciśnij Zastosuj, żeby otworzyć radio ponownie.

settings-radio-no-receivers-press-rescan = brak odbiorników — naciśnij Wyszukaj ponownie

settings-radio-which-rates-receiver-has-depends = Jakie szybkości ma odbiornik, zależy od modelu i firmware. Działa po Zastosuj.

settings-radio-every-rate-any-hf-model = każda szybkość oferowana przez jakikolwiek model HF+ — podłącz jeden, żeby zobaczyć jego własne

settings-radio-receiver-s-own-gain-control = Własna regulacja wzmocnienia odbiornika. Zostaw włączoną do zwykłego słuchania; wyłącz, żeby ręcznie ustawić tłumik do pomiarów.

settings-radio-agc-threshold = Próg AGC

settings-radio-high = Wysoki

settings-radio-high-trades-little-sensitivity-headroom = Wysoki oddaje trochę czułości za zapas wobec silnych sąsiadów — właściwe ustawienie na zatłoczonym paśmie w nocy.

settings-radio-front-end-attenuation-gain-0 = Tłumienie wejścia, jako wzmocnienie — 0 dB to brak. Działa tylko przy wyłączonym AGC.

settings-radio-preamp = Przedwzmacniacz

settings-radio-hf-low-noise-amplifier-buys = Niskoszumny wzmacniacz KF. Daje czułość kosztem intermodulacji, więc domyślnie jest wyłączony — co zwykle jest właściwe przy prawdziwej antenie.

settings-radio-lna = LNA włączony

settings-radio-frequency-calibration = Kalibracja częstotliwości

settings-radio-parts-per-billion-receiver-s = Części na miliard — własna jednostka tego odbiornika, tysiąc razy dokładniejsza niż ppm używane przez RTL-SDR. Nic tutaj nigdy nie jest zapisywane do pamięci flash odbiornika: to zastępuje zapisaną wartość tylko na czas sesji.

settings-radio-use-receiver-s-stored-value = Używaj wartości zapisanej w odbiorniku

settings-radio-ppb = {" "}ppb

settings-radio-feed-dc-up-coax = Podawaj DC przez kabel

settings-radio-not-every-hf-has-one = Nie każdy HF+ to ma; w odbiorniku bez tego nic to nie robi.

settings-radio-host-dsp = DSP na komputerze

settings-radio-image-balancer-zero-if-offset = Korektor obrazu, przesunięcie zero-IF i oscylator dostrajający. Wyłącz tylko, żeby zobaczyć surowe wyjście sprzętu — po wyłączeniu na szybkościach zero-IF pojawia się lustrzane odbicie, a częstotliwość jest dokładna tylko do najbliższego kiloherca.

settings-radio-correct-image-fine-tune = Koryguj obraz i dostrajaj dokładnie

settings-radio-receive-only-no-soapysdr-no = Tylko odbiór. Nie wymaga SoapySDR ani libairspyhf. Poniżej dolnej granicy syntezera stroi oscylator na komputerze, dzięki czemu ten odbiornik sięga VLF. Odbiornik i częstotliwość próbkowania działają po Zastosuj; wszystko inne działa od razu przy zmianie.

settings-radio-not-yet-verified-against-real-3 = Jeszcze niesprawdzone na prawdziwym sprzęcie. Jeśli coś działa źle, wyślij raport diagnostyczny — zawiera każde polecenie wymienione z odbiornikiem i pierwsze bajty strumienia próbek zdekodowane jako pary I/Q.

settings-radio-no-airspy-r2-mini-found = Nie znaleziono Airspy R2 ani Mini — naciśnij Wyszukaj ponownie

settings-radio-read-receiver = odczytane z tego odbiornika

settings-radio-r2-mini-offer-different-rates = R2 i Mini oferują różne szybkości i nie da się ich odróżnić, dopóki któryś nie jest otwarty

settings-radio-rate-you-get-receiver-s = To szybkość, którą dostajesz. ADC odbiornika pracuje z dwukrotnością — digitalizuje sygnał rzeczywisty, a sdroxide robi z niego na komputerze zespolone pasmo podstawowe.

settings-radio-gain-curve = Krzywa wzmocnienia

settings-radio-step-along-curve-above-not = Krok wzdłuż krzywej powyżej, a nie wartość w dB — LNA, mikser i VGA tunera ruszają się razem, a ile wart jest każdy krok, zależy od krzywej i pasma. 0 to cichy koniec.

settings-radio-tuner-agc = AGC tunera

settings-radio-lna-2 = LNA

settings-radio-hands-lna-tuner-s-own = Oddaje LNA własnej pętli tunera, z pominięciem krzywej.

settings-radio-mixer = Mikser

settings-radio-same-mixer-stage = To samo dla stopnia miksera.

settings-radio-loop-running-gain-slider-no = Gdy pętla działa, suwak wzmocnienia nie ustawia już stopnia, który ona przejęła — pętla go nadpisuje.

settings-radio-dc-antenna-port = DC na porcie antenowym

settings-radio-t-12-bit-packing = Pakowanie 12-bitowe

settings-radio-third-less-usb-traffic-leave = O jedną trzecią mniej ruchu USB. Zostaw włączone: to urządzenie USB 2.0, a najwyższa szybkość to 30 MB/s spakowane wobec 40 niespakowanych. Działa po ponownym połączeniu.

settings-radio-dc-removal = Usuwanie DC

settings-radio-remove-adc-s-offset = Usuwaj offset ADC

settings-radio-turn-off-see-raw-hardware = Wyłącz, żeby zobaczyć surowe wyjście sprzętu. Warto wiedzieć, gdzie trafia prążek: offset ląduje na brzegu zakresu, a nie na środku, bo sygnał jest po drodze przesuwany o ćwierć częstotliwości próbkowania.

settings-radio-every-command-exchanged-receiver-sample = Każde polecenie wymienione z odbiornikiem, obliczenia częstotliwości próbkowania i pierwsze próbki zdekodowane jako I/Q.

settings-radio-receive-only-24-1800-mhz = Tylko odbiór, 24–1800 MHz. Nie wymaga SoapySDR ani libairspy. Odbiornik, częstotliwość próbkowania i pakowanie działają po Zastosuj; wszystko inne działa od razu przy zmianie.

settings-radio-not-yet-verified-against-real-4 = Jeszcze niesprawdzone na prawdziwym sprzęcie. Jeśli coś działa źle, wyślij raport diagnostyczny — zawiera każde polecenie wymienione z odbiornikiem, obliczenia szybkości i pierwsze próbki zdekodowane jako pary I/Q.

settings-radio-no-hydrasdr-rfone-found-press = Nie znaleziono HydraSDR RFOne — naciśnij Wyszukaj ponownie

settings-radio-these-are-rates-receiver-turned = to szybkości, które okazały się mieć ten odbiornik

settings-radio-receiver-only-reports-three-these = odbiornik podaje tylko trzy z nich; reszta jest w alternatywnej tabeli firmware i starsza wersja może jej nie mieć

settings-radio-rf-input = Wejście RF

settings-radio-antenna-sma-only-socket-bias = Gniazdo SMA anteny — jedyne z bias tee za nim.

settings-radio-cable-socket-no-bias-tee = Gniazdo kablowe. Tu nie ma bias tee; sprzęt ma je tylko na ANT.

settings-radio-powers-active-antenna-preamp-down-2 = Zasila antenę aktywną albo przedwzmacniacz przez kabel. Ma to tylko gniazdo ANT — dwa porty kablowe to zwykłe wejścia.

settings-radio-third-less-usb-traffic-leave-2 = O jedną trzecią mniej ruchu USB. Zostaw włączone: to urządzenie USB 2.0, a najwyższa szybkość to 36 MB/s spakowane wobec 48 niespakowanych. Działa po ponownym połączeniu.

settings-radio-one-these-boards-1d50-60a1 = Jedna z tych płytek jest na 1d50:60a1, identyfikatorze USB, który prototypy HydraSDR dzielą z Airspy R2 i Mini. sdroxide po otwarciu sprawdza firmware i powie, jeśli wybrano zły interfejs, w którąkolwiek stronę.

settings-radio-receive-only-24-1800-mhz-2 = Tylko odbiór, 24–1800 MHz. Nie wymaga SoapySDR ani libhydrasdr. Odbiornik, częstotliwość próbkowania i pakowanie działają po Zastosuj; wszystko inne działa od razu przy zmianie.

settings-radio-re-list-fobos-sdrs-no = Wylistuj ponownie Fobos SDR. Żadne urządzenie nie jest otwierane, więc można to nacisnąć podczas odbioru.

settings-radio-no-fobos-sdr-found-press = Nie znaleziono Fobos SDR — naciśnij Wyszukaj ponownie

settings-radio-input-2 = Wejście

settings-radio-through-tuner-lna-vga-mixer = Przez tuner: LNA, VGA i własny zakres częstotliwości miksera.

settings-radio-direct-sampling-hf1-antenna-input = Bezpośrednie próbkowanie na wejściu anteny HF1 — bez tunera, bez wzmocnienia LNA/VGA, strojone całkowicie programowo.

settings-radio-direct-sampling-hf2-antenna-input = Bezpośrednie próbkowanie na wejściu anteny HF2, tak samo jak HF1.

settings-radio-both-real-adc-channels-once = Oba rzeczywiste kanały ADC naraz, łączone przez filtr diversity poniżej — wytłumione źródło zakłóceń albo połączone dwie zanikające drogi.

settings-radio-direct-sampling-tuner-so-lna = Bezpośrednie próbkowanie — tuner (a więc wzmocnienie LNA/VGA) nie jest w torze. Szybkość poniżej to cel dla programowego konwertera w dół, a nie ustawienie sprzętowe, więc osiągnięta szybkość może się od niej różnić.

settings-radio-receiver-s-own-reported-rates = szybkości podane przez ten odbiornik

settings-radio-measured-one-real-unit-connect = zmierzone na jednym prawdziwym egzemplarzu — podłącz ten odbiornik i wyszukaj ponownie, żeby zobaczyć jego własną listę

settings-radio-clock-source = Źródło zegara

settings-radio-external-reference = Wzorzec zewnętrzny

settings-radio-diversity-taps = Odczepy diversity

settings-radio-taps = {" "}odczepów

settings-radio-one-tap-gain-phase-null = Jeden odczep to wzmocnienie i faza — minimum na jednej częstotliwości, które pogarsza się po obu stronach, czyli wszystko, co potrafi analogowy fazer. Każdy kolejny odczep to jeden okres próbki różnicy dróg między HF1 i HF2, którą filtr może wyrównać, i to zamienia to wycięcie w pasmo ciche na całej szerokości.

settings-radio-receive-only-rf-port-tuner = Tylko odbiór. Działają port RF (tuner), HF1/HF2 (bezpośrednie próbkowanie, dekodowane programowo) i HF1+HF2 (oba naraz, łączone przez filtr diversity). Odbiornik, wejście i częstotliwość próbkowania działają po Zastosuj; wzmocnienie, źródło zegara i odczepy działają od razu przy zmianie — tryb, szybkość adaptacji i zatrzymanie filtra diversity są we własnym polu DIV głównego okna, gdy to radio jest wybrane.

settings-radio-no-hackrf-found-press-rescan = Nie znaleziono HackRF — naciśnij Wyszukaj ponownie

settings-radio-front-end-amplifier-8-db = Wzmacniacz wejściowy, w krokach 8 dB. To stopień, który zmienia czułość — i który przesterowuje się pierwszy na prawdziwej antenie.

settings-radio-baseband-amplifier-after-mixer-2 = Wzmacniacz pasma podstawowego za mikserem, w krokach 2 dB. Zwiększ go dla słabego sygnału, zanim sięgniesz po LNA.

settings-radio-rf-amp = Wzmacniacz RF

settings-radio-one-switch-shared-transmit-setting = Jeden przełącznik, wspólny z ustawieniem nadawania poniżej — radio stosuje to, które należy do kierunku, w który przechodzi. Na prawdziwej antenie zwykle właściwe jest wyłączone.

settings-radio-hackrf-pro-chooses-itself-three = HackRF Pro wybiera to sam — trzy czwarte częstotliwości próbkowania, filtrowane w FPGA — i ignoruje wszystko, o co prosi komputer.

settings-radio-leave-automatic-choosing-one-too = Zostaw Automatycznie. Wybór za wąskiego nie tylko łagodzi brzegi pasma — wycofuje przesunięcie LO, które trzyma prążek DC z dala od Twojego sygnału.

settings-radio-about-3-v-50-ma = Około 3 V przy 50 mA przez kabel, dla anteny aktywnej albo przedwzmacniacza. Tylko HackRF One lub Pro; Jawbreaker i rad1o nie mają takiego układu.

settings-radio-remove-dc-mirror-image = Usuwaj DC i lustrzane odbicie

settings-radio-zero-if-radio-so-own = To radio zero-IF, więc jego własny przeciek LO leży w środku zakresu, a błąd kwadratury miksera kładzie na nim lustrzane odbicie. Wyłączenie pokazuje surowe wyjście sprzętu, co jest szybkim sposobem odróżnienia problemu sterownika od problemu DSP.

settings-radio-corrects-reference-oscillator = Koryguje oscylator wzorcowy.

settings-radio-transmit = Nadawanie

settings-radio-transmitter = Nadajnik

settings-radio-off-default-while-off-backend = Domyślnie wyłączone. Gdy to jest wyłączone, sterownik w ogóle nie udostępnia kanału nadawania, więc nic nie może kluczować radia. Działa po ponownym połączeniu.

settings-radio-tx-vga-gain = Wzmocnienie VGA TX

settings-radio-transmit-driver-amplifier-drive-applied = Wzmacniacz sterujący nadawania. Wysterowanie jest stosowane cyfrowo przed tym stopniem, więc zostaw Wysterowanie wysoko, a poziom wyjściowy ustaw tutaj — zmniejszanie Wysterowania zamiast tego uruchamia DAC na ułamku pełnej skali i zwiększa intermodulację.

settings-radio-same-switch-receive-setting-above = Ten sam przełącznik co ustawienie odbioru powyżej, stosowany, gdy radio zmienia kierunek.

settings-radio-transmit-armed-into-dummy-load = Nadawanie jest uzbrojone. Na sztuczne obciążenie, dopóki go nie zmierzysz: harmoniczne HackRF są na tyle silne, że wymagają zewnętrznego filtra dolnoprzepustowego dla pasma, na którym jesteś, a to półdupleks, więc odbiór zatrzymuje się na czas każdego nadawania.

settings-radio-every-command-exchanged-radio-session = Każde polecenie wymienione z radiem w tej sesji, po kolei, łącznie z sekwencją wokół każdego kluczowania.

settings-radio-dc-7-25-ghz-half = DC – 7,25 GHz, półdupleks. Nie wymaga SoapySDR, libusb ani libhackrf. Radio i częstotliwość próbkowania działają po Zastosuj; wszystko inne działa od razu przy zmianie. Granice pasma pochodzą z firmware: HackRF jest specyfikowany na 1 MHz – 6 GHz (100 kHz w Pro) i poza tym jest silnie tłumiony, ale się tam stroi.

settings-radio-ask-sdrplay-api-service-device = Poproś usługę SDRplay API o listę urządzeń. Nic nie jest otwierane, więc można to nacisnąć podczas odbioru.

settings-radio-no-rsps-press-rescan-needs = brak RSP — naciśnij Wyszukaj ponownie (wymaga usługi SDRplay API)

settings-radio-both-tuners-running-api-fixes = Gdy działają oba tunery, API ustala ADC na 6 MHz i oddaje 2 Msps z niskiej p.cz. — więc 2 Msps to najszerszy zakres, a węższe to jego decymacja. Działa po Zastosuj.

settings-radio-rates-below-2-msps-run = Szybkości poniżej 2 Msps uruchamiają ADC na 2 Msps i decymują w usłudze. Działa po Zastosuj.

settings-radio-reduced-adc-resolution = {"  "}(zmniejszona rozdzielczość ADC)

settings-radio-if-bandwidth = Szerokość pasma IF

settings-radio-tuner-s-analog-filter-auto = Filtr analogowy tunera. Auto wybiera najszerszy, który pasuje do częstotliwości próbkowania. Działa po Zastosuj.

settings-radio-rsp-s-own-if-gain = Własna pętla wzmocnienia IF RSP, prowadzona przez usługę API. Wyłączona oddaje Ci suwak wzmocnienia IF — ustawienie do pomiarów i cyfrowych trybów słabych sygnałów.

settings-radio-agc-set-point = Punkt pracy AGC

settings-radio-signal-level-loop-holds-adc = Poziom sygnału, na jakim pętla trzyma ADC. Niższy zostawia więcej zapasu na sygnały poza kanałem. Jak nisko może zejść, zależy od częstotliwości próbkowania — powyżej 8,064 Msps przetwornik ma mniej zapasu, a powyżej 9,216 Msps jeszcze mniej.

settings-radio-rsp-s-native-gain-unit = Natywna jednostka wzmocnienia RSP: 20 dB to maksymalne wzmocnienie (0 z rozszerzonym zakresem poniżej), 59 dB minimalne. Działa od razu. Ignorowane, gdy działa AGC — pętla wtedy przejmuje tę wartość, a S-metr pokazuje, na czym się ustaliła.

settings-radio-extended-if-range = Rozszerzony zakres IF

settings-radio-lets-if-gain-reduction-go = Pozwala redukcji wzmocnienia IF zejść poniżej 20 dB, do 0 — ostatnie 20 dB wzmocnienia, jakie ma odbiornik. Wyłączone to domyślne ustawienie API i właściwe do zwykłego słuchania, bo dół zakresu to miejsce, gdzie RSP najłatwiej przesterować. Warto włączyć dla słabych sygnałów, gdy LNA jest już na 0. Pozwala też punktowi pracy AGC wejść do 0 dBFS. Działa od razu.

settings-radio-allow-if-gain-reduction-below = Pozwól na redukcję wzmocnienia IF poniżej 20 dB

settings-radio-front-end-attenuation-steps-0 = Tłumienie wejścia w krokach: 0 to maksymalne wzmocnienie, każdy krok w górę włącza więcej tłumienia. Niektóre pasma mają mniej kroków — sterownik przycina i zachowuje Twój wybór na powrót, a suwak kończy się na tym, co przyjmie pasmo, na którym jest radio. Wyższy wybór zrobiony na innym paśmie jest zachowywany i nadal pokazywany obok. Działa od razu.

settings-radio-t-0-max-gain = 0 = maks. wzmocnienie

settings-radio-reference-error-parts-per-million-2 = Błąd wzorca w częściach na milion, stosowany przez samo urządzenie. Działa od razu.

settings-radio-radio-s-tuner = Tuner tego radia

settings-radio-tuner = Tuner

settings-radio-which-rspduo-s-two-tuners = Na którym z dwóch tunerów RSPduo słucha to radio. Drugi należy do radia skonfigurowanego dla niego — daj mu ten sam odbiornik i drugi tuner. Działa po Zastosuj.

settings-radio-which-rspduo-s-two-tuners-2 = Który z dwóch tunerów RSPduo ma antenę, której słuchasz. Drugi ma drugą antenę. Działa po Zastosuj.

settings-radio-which-rspduo-s-two-tuners-3 = Który z dwóch tunerów RSPduo uruchamiać (jeden naraz). Działa po Zastosuj.

settings-radio-applies-immediately = Działa od razu.

settings-radio-dab-notch = Wycięcie DAB

settings-radio-hardware-notch-over-165-230 = Sprzętowe wycięcie na paśmie DAB 165–230 MHz. Działa od razu.

settings-radio-hdr-mode = Tryb HDR

settings-radio-enable-below-2-mhz = Włącz poniżej 2 MHz

settings-radio-rspdx-s-high-dynamic-range =
    Tor o wysokiej dynamice RSPdx dla fal długich/średnich. Działa od razu.

    Jeszcze nie działa: w jedynym RSPdx, na którym go próbowano, włączenie wycisza odbiornik — przy każdym sprawdzonym środku, filtrze, porcie, wzmocnieniu i szybkości. Czegokolwiek ten tryb potrzebuje, nie ma tego w udokumentowanym API, a znalezienie tego to czyjeś następne zadanie. Zostaw wyłączone, chyba że to Ty szukasz.

    Co wiadomo: to nie jest tryb, który podąża za częstotliwością. Tor ma stały filtr analogowy, zbudowany tylko na środki wymienione przy filtrze poniżej, więc strojenie gdziekolwiek indziej nie mogłoby działać, nawet gdy reszta zacznie.

settings-radio-hdr-filter = Filtr HDR

settings-radio-feed-4-7-v-dc = Podawaj ~4,7 V DC przez kabel

settings-radio-second-tuner = Drugi tuner

settings-radio-rspduo-two-whole-tuners-one = RSPduo to dwa pełne tunery na jednej płytce, taktowane z jednego wzorca. Uruchom oba, a słyszą swoje zakresy w tej samej chwili z tego samego zegara — co czyni dwie anteny na nich koherentnymi, z fazą względną zależną od kabli, a nie od przypadku, i pozwala je połączyć. Albo zostaw je osobno: tunery stroją się niezależnie, więc drugi może być drugim radiem na własnym paśmie.

settings-radio-run-both-tuners = Uruchom oba tunery

settings-radio-puts-rspduo-api-s-dual = Przełącza RSPduo w tryb dwóch tunerów API, gdzie ADC jest ustalony na 6 MHz, a najszerszy zakres to 2 Msps. Działa po Zastosuj, bo tryb wybiera się przy otwieraniu urządzenia.

settings-radio-used = Do czego

settings-radio-what-other-tuner-takes-effect = Do czego służy drugi tuner. Działa po Zastosuj — tak jak w ogóle uruchomienie obu, wybiera się to przy otwieraniu płytki.

settings-radio-add-second-radio-settings-radio = Dodaj drugie radio (Ustawienia → Radio → +), daj mu ten sam odbiornik i drugi tuner RSPduo i też ustaw uruchamianie obu tunerów — które radio pierwsze otworzy płytkę, przełącza ją w tryb dwóch tunerów, więc oba muszą tego oczekiwać. Potem stroją się niezależnie: KF na jednej karcie, VHF na drugiej, z jednej płytki. Dzielą jeden zegar ADC, więc oba pracują z częstotliwością próbkowania, o którą poprosiło radio, które otworzyło płytkę, i żadne nie może nadawać.

settings-radio-what-do = Co z nim zrobić

settings-radio-lna-state-2 = Jego stan LNA

settings-radio-second-tuner-s-own-front = Własne tłumienie wejścia drugiego tunera. Ustaw tak, żeby obie anteny pokazywały mniej więcej ten sam poziom szumów: na tym opiera się cała reszta, bo łączenie waży obie gałęzie według ich szumu, a przesterowane drugie wejście daje filtrowi zniekształconą kopię zakłócenia — której nie da się odjąć od niezniekształconej. Działa od razu.

settings-radio-if-gain-reduction-2 = Jego redukcja wzmocnienia IF

settings-radio-second-tuner-s-if-gain = Wzmocnienie IF drugiego tunera, w natywnej jednostce RSP: 20 dB to maksymalne wzmocnienie. Ignorowane, gdy działa AGC — a stałe wzmocnienie to to, czego chce filtr, więc wyłączenie AGC opłaca się przy minimum, które chcesz utrzymać.

settings-radio-filter-length = Długość filtra

settings-radio-one-tap-gain-phase-null-2 = Jeden odczep to wzmocnienie i faza — minimum na jednej częstotliwości, które pogarsza się po obu stronach, czyli wszystko, co potrafi analogowy fazer. Każdy kolejny odczep to jeden okres próbki różnicy dróg między dwiema antenami, którą filtr może wyrównać, i to zamienia to wycięcie w pasmo ciche na całej szerokości.

settings-radio-adaptation-2 = Adaptacja

settings-radio-slow-steady-left-converging-inside = Z lewej powoli i stabilnie, z prawej zbiega w ułamku sekundy i widocznie szuka. Zacznij szybko, żeby znaleźć minimum, potem je zatrzymaj.

settings-radio-stop-filter-moving-reach-moment = Zatrzymaj zmiany filtra. Użyj tego, gdy tylko pojawi się minimum: filtr, który dalej się dostosowuje, wyceluje w to, co stanie się najgłośniejsze, a na cichym paśmie to stacja, której słuchasz.

settings-radio-restart = Restart

settings-radio-zero-filter-find-null-again = Wyzeruj filtr i znajdź minimum od nowa.

settings-radio-nothing-here-can-tell-wanted = Nic tutaj nie odróżni pożądanego sygnału od niepożądanego — filtr wie tylko, co dwie anteny mają wspólnego. W trybie Cancel druga antena ma słyszeć źródło zakłóceń i jak najmniej pasma, inaczej posłusznie wytłumi także stację. W trybie Combine obie mają słyszeć tę samą stację. Głębokość minimum jest co kilka sekund zapisywana w logu.

settings-radio-not-yet-verified-against-rspduo = Jeszcze niesprawdzone na RSPduo: praca z dwoma tunerami jest tu napisana na podstawie API SDRplay, a nie zmierzona na sprzęcie.

settings-radio-no-receiver-listed-check-against = Nie ma odbiornika na liście, z którym można to sprawdzić — naciśnij Wyszukaj ponownie albo sprawdź w logu, co faktycznie zostało otwarte.

settings-radio-receive-only-1-khz-2 = Tylko odbiór, 1 kHz–2 GHz. Wymaga usługi producenta SDRplay API (sdrplay.com/api) — RSP po pierwszym RSP1 nie mają otwartego protokołu. Urządzenie, częstotliwość próbkowania, szerokość pasma i tuner RSPduo działają po Zastosuj; wszystko inne działa od razu przy zmianie.

settings-radio-board = Płytka

settings-radio-first-one-found-2 = Pierwsza znaleziona

settings-radio-receive-chain = Tor odbioru

settings-radio-both-chains-tune-together-they = Oba tory stroją się razem — dzielą jeden syntezer — ale to osobne wejścia na osobnych gniazdach. Wybierz ten, na którym jest Twoja antena; to ustawienie, po które sięgasz, gdy jeden tor ma przeróbkę dopasowania KF, a drugi jest fabryczny.

settings-radio-receive-gain = Wzmocnienie odbioru

settings-radio-one-combined-figure-which-limesuite = Jedna łączna wartość, którą LimeSuite sam rozkłada na LNA, TIA i PGA. Przyjmuje całe decybele, więc wszystko dokładniejsze jest obcinane.

settings-radio-receive-port = Port odbioru

settings-radio-automatic-follows-frequency-lnal-low = Automatycznie podąża za częstotliwością: LNAL nisko, LNAH wysoko — chyba że poniżej podłączony jest LimeRFE, który ma jeden kabel do jednego gniazda, i wtedy na każdej częstotliwości jest LNAW. Wskaż gniazdo, do którego jest podłączony Twój, jeśli to nie to. Do którego toru należy gniazdo, wybierasz powyżej.

settings-radio-t-0-follows-sample-rate-worth = 0 podąża za częstotliwością próbkowania. Warto tak zostawić: filtr węższy niż ćwierć zakresu po cichu wycofuje przesunięcie LO zero-IF, co kładzie przeciek LO z powrotem na sygnale, którego słuchasz.

settings-radio-following-rate = według częstotliwości

settings-radio-corrections = Korekcje

settings-radio-host-iq-dc-correction = Korekcja IQ / DC na komputerze

settings-radio-adaptive-image-dc-removal-side = Adaptacyjne usuwanie obrazu i DC po tej stronie, ponad własną kalibrację układu. Wyłączenie to sposób jednym kliknięciem na odróżnienie problemu sterownika od problemu DSP.

settings-radio-calibrate-automatically = Kalibruj automatycznie

settings-radio-runs-chip-s-own-dc = Uruchamia własną kalibrację offsetu DC i obrazu układu przy otwarciu radia i ponownie, gdy częstotliwość ustali się na nowym paśmie albo innym gnieździe. Te liczby są mierzone na jednej częstotliwości i gdzie indziej są złe, a tym zwykle jest nośna siedząca na środku zakresu. Kosztuje każdorazowo około sekundy.

settings-radio-calibrate-now = Kalibruj teraz

settings-radio-stalls-receiver-better-part-second = Zatrzymuje odbiornik na dobrą część sekundy.

settings-radio-second-aerial = Druga antena

settings-radio-socket = Jej gniazdo

settings-radio-same-first = Takie jak pierwsza

settings-radio-gain-2 = Jej wzmocnienie

settings-radio-set-low-coupled-sample-your = Ustaw NISKO. Sprzężona próbka Twojego nadajnika to silny sygnał, a tor sprzężenia wysterowany do kompresji źle mierzy charakterystykę wzmacniacza — uczy korekcję jej własnych zniekształceń. Zacznij od dołu i użyj tłumika sprzęgacza.

settings-radio-set-so-both-aerials-show = Ustaw tak, żeby obie anteny pokazywały mniej więcej ten sam poziom szumów. Na tym opiera się całość: łączenie waży obie gałęzie według ich szumu, a drugi tor wysterowany do kompresji daje filtrowi zniekształconą kopię zakłócenia — której nie da się odjąć od niezniekształconej.

settings-radio-table-steps-2 = Kroki tabeli

settings-radio-how-finely-correction-follows-amplifier = Jak dokładnie korekcja podąża za charakterystyką wzmacniacza. Więcej kroków śledzi ostrzejsze kolano, ale każdy trzeba wyuczyć z próbek, które do niego trafiły — a góra histogramu amplitud mowy jest uboga. Trzydzieści dwa wystarczy dla gładkiej krzywej, jaką naprawdę ma wzmacniacz KF. Zmiana zaczyna korekcję od nowa.

settings-radio-how-hard-each-block-feedback = Jak mocno każdy blok sprzężenia przesuwa korekcję. Charakterystyka wzmacniacza się nie zmienia, więc nie ma pośpiechu — środek uśrednia szum z kilku nadawań.

settings-radio-keep-correction-curve-learned-clean = Zachowaj korekcję taką, jaka jest. Krzywa wyuczona na czystym nadawaniu jest warta zatrzymania, a wzmacniacz do następnego się nie zmieni.

settings-radio-forget-correction-learn-again = Zapomnij korekcję i naucz się jej od nowa.

settings-radio-directional-coupler-amplifier-s-output = Sprzęgacz kierunkowy na wyjściu wzmacniacza idzie do tego toru, a nadajnik porównuje to, co wróciło, z tym, co chciał wysłać — i wysyła odwrotność różnicy, więc to, co wychodzi ze wzmacniacza, jest proste. O dwadzieścia kilka decybeli mniej intermodulacji na cudzych łącznościach, przy zachowaniu mocy wzmacniacza. Korekcja zostaje jednostkowa, dopóki sprzężenie nie zgra się z nadawaniem, więc niepodłączony sprzęgacz nic nie kosztuje; i nigdy nie poprosi przetwornika o więcej niż pełna skala, więc tor sprzężenia czytający bzdury nie może niczego przesterować. Jak jej idzie, jest zapisywane w logu podczas nadawania.

settings-radio-transmit-not-armed-so-there = Nadawanie nie jest uzbrojone, więc nie ma tu czego korygować.

settings-radio-off-interface-publishes-no-transmit = Gdy to jest wyłączone, interfejs w ogóle nie udostępnia kanału nadawania, więc nic nie może kluczować radia.

settings-radio-transmit-gain = Wzmocnienie nadawania

settings-radio-transmit-port = Port nadawania

settings-radio-board-s-two-transmit-sockets = Dwa gniazda nadawania płytki to dwie różne sieci dopasowujące, a nie dwa wyjścia z tej samej: BAND1 (TX_1) obejmuje 30 MHz do 1,9 GHz, a BAND2 (TX_2) to port 13 cm. Nadawanie na paśmie amatorskim poniżej 23 cm z BAND2 kieruje sygnał do sieci dopasowującej, która prawie nic z niego nie przepuszcza — każde ustawienie wygląda poprawnie, Wysterowanie jest takie, jak ustawisz, a miernik mocy stoi na zerze. Zostaw Automatycznie, a będzie podążać za częstotliwością.

settings-radio-limesdr-transmits-about-100-khz = LimeSDR nadaje od około 100 kHz do 3,8 GHz bez żadnej własnej filtracji. Użyj filtra dolnoprzepustowego, odpowiedniego kanału LimeRFE albo sztucznego obciążenia.

settings-radio-limerfe-front-end = Moduł wejściowy LimeRFE

settings-radio-connected = Podłączony przez

settings-radio-limerfe-s-own-micro-usb = Własny port micro-USB LimeRFE, nie radia. 9600 bodów, ustalone przez jego firmware.

settings-radio-receive-connector = Złącze odbioru

settings-radio-transmit-connector = Złącze nadawania

settings-radio-follow-dial = Podążaj za częstotliwością

settings-radio-switch-filters-match-operating-frequency = Przełączaj filtry według częstotliwości pracy, zanim pojawi się jakikolwiek sygnał RF. Strojenie w obrębie jednego pasma niczego nie wysyła łączem sterującym.

settings-radio-relays = Przekaźniki

settings-radio-receive-attenuator = Tłumik odbioru

settings-radio-notch-filter = Filtr wycinający

settings-radio-fan = Wentylator

settings-radio-worth-having-any-sustained-transmitting = Warto mieć włączony przy każdym dłuższym nadawaniu.

settings-radio-automatic-board-receives-switched-transmit = W trybie Automatycznie płytka odbiera i jest przełączana na nadawanie przy kluczowaniu, a z powrotem przy jego końcu — przy każdym okablowaniu. Jej kanały amatorskie mają jeden filtr z przełącznikiem nadawanie/odbiór po obu stronach, więc płytka poproszona o oba naraz kładzie ten przełącznik na nadajniku i przestaje cokolwiek słyszeć. Kanał 30 MHz jest dostępny tylko przez J5, które jest jednym złączem dla obu kierunków; powyżej nadawanie z J4 trzyma tor odbioru z dala od złącza, którym steruje wzmacniacz.

settings-radio-limesdr-support-has-not-been = Obsługa LimeSDR nie została sprawdzona na sprzęcie. To zapis ostatniej sesji, do zgłoszenia problemu.

settings-radio-gains-filters-corrections-antenna-sockets = Wzmocnienia, filtry, korekcje, gniazda antenowe i każda regulacja LimeRFE — złącza, pasmo, przekaźniki, tłumik, wycięcie i wentylator — działają od razu. Płytka, tor odbioru, częstotliwość próbkowania, uzbrojenie nadawania i połączenie LimeRFE działają po Zastosuj.

settings-radio-fill-from = WYPEŁNIJ Z { $name }

settings-radio-decimation-auto = Automatycznie (najbliższe { $khz } kHz)

settings-radio-decimation-stage-server = Stopień { $stage } — szybkość serwera ÷ { $divisor }

settings-radio-decimation-stage = Stopień { $stage } — szybkość ÷ { $divisor }

settings-radio-kiwi-receive-only = Tylko odbiór — to czyjaś antena. Panadapter to ~12 kHz, które odbiornik wysyła jako I/Q, podążające za częstotliwością; widok pasma nad nim to jego własny wodospad, a strojenie po nim przestraja odbiornik. Około { $rate } kB/s podczas połączenia. Naciśnij „Zastosuj / połącz ponownie”, żeby przełączyć bez restartu.

settings-radio-connected-detail = Połączono: { $detail }

settings-radio-failed = Błąd: { $error }

settings-radio-pluto-buffer = ≈ { $ms } ms, { $kib } KiB na transfer

settings-radio-driver-settings = Ustawienia { $driver }

settings-radio-rx888-coverage = Zakres 0–{ $mhz } MHz, { $mbytes } MB/s przez USB

settings-radio-rx888-digitised = z { $mhz } MHz digitalizowanych

settings-radio-elad-16-bit = { $khz } kHz (próbki 16-bitowe)

settings-radio-elad-pad = Tłumik { $db } dB włączony

settings-radio-hackrf-rx-preamp = Przedwzmacniacz { $db } dB przy odbiorze

settings-radio-hackrf-tx-preamp = Przedwzmacniacz { $db } dB przy nadawaniu

settings-radio-device-not-found = { $device } (nie znaleziono)

settings-radio-lime-chain = Tor { $n } (RX{ $n }_*)

settings-radio-lime-chain-tx = Tor { $n } (RX{ $n }_* / TX{ $n }_*)

settings-radio-lime-second-chain = Drugi tor odbioru płytki, na gniazdach { $sockets }. Dzieli syntezer, więc słyszy ten sam zakres w tej samej chwili co pierwszy — co pozwala mu nieść drugą antenę albo próbkę Twojego nadajnika.

settings-radio-tx-blocked = Nadawanie zablokowane: { $reason }

settings-radio-rfe-rx-fallback = Przy odbiorze na { $port } te pasma przechodzą na nieodfiltrowany tor szerokopasmowy: { $bands }.

settings-radio-rfe-tx-fallback = Przy nadawaniu na { $port } te pasma przechodzą na tor szerokopasmowy — bez wzmacniacza pasmowego i bez filtracji: { $bands }.

settings-radio-no-such-baud = radio nie ma ustawienia { $baud } bodów — zamiast tego zostanie użyte { $default }

settings-radio-icom-scope-hint =
    Przesyła własny obraz skopu radia przez łącze CI-V i rysuje go jako panadapter — jedyny obraz pasma, jaki może dać radio przekazujące zdemodulowany dźwięk, bo wysyłany dźwięk to to, co już przeszło przez jego filtr.

    Wymaga przygotowania radia: CI-V USB Baud Rate na 115200 i CI-V USB Port na „Unlink from {"["}REMOTE]” (oba w SET > Connectors > CI-V), a szybkość powyżej ustawiona tak samo — poniżej { $min_baud } przemiatania nie mieszczą się w łączu i skop zostaje wyłączony.

    Przemiatania dzielą wewnętrzną magistralę USB radia z jego kartą dźwiękową. Jeśli przy włączonym skopie odbierany dźwięk zacznie się rwać, to pole wyłącz w pierwszej kolejności.

settings-radio-rx-tx-words = { $rx } / TX { $tx }

settings-radio-soapy-native = Sprzęt powyżej jest obsługiwany bezpośrednio przez sdroxide: { $names }. Wybranie tamtego interfejsu powyżej daje jego własne ustawienia — stopnie wzmocnienia, filtry i wycięcia, których SoapySDR nie potrafi wyrazić — i nie wymaga modułu SoapySDR.

settings-radio-rx888-width-hint = Ile digitalizowanego widma panadapter pokazuje naraz. Cały łańcuch DSP pracuje z tą szerokością, więc szerzej to proporcjonalnie większe obciążenie procesora — 1/2 to całe pasmo na wodospadzie i poważna ilość obliczeń. Powyżej punktu przejścia na VHF ({ $crossover } MHz) panadapter nie patrzy na antenę, tylko na p.cz. tunera, która ma 8 MHz szerokości i stoi na { $if_centre } MHz — więc nic szerszego niż { $widest } nie da się na niej wyśrodkować, a dodatkowa szerokość to martwe widmo obok sygnału, a nie więcej sygnału.

settings-radio-sdrplay-serial-missing = Numer seryjny { $serial } nie należy do odbiorników zgłaszanych przez usługę SDRplay. Wybierz jeden z odbiorników z listy albo podłącz ten ponownie i naciśnij Wyszukaj ponownie.

settings-radio-hdr-filter-hint =
    Filtr analogowy przed torem HDR — inna regulacja niż szerokość pasma samego odbiornika. Każde ustawienie jest zbudowane na stały zestaw środków i gdzie indziej nic nie robi; to jest zbudowane na { $centres }. Działa od razu.

    Sam tor jeszcze nie działa — zobacz przełącznik powyżej — więc to wybiera filtr dla trybu, który obecnie milczy.

settings-radio-rspduo-only = Tylko RSPduo ma drugi tuner, a wybrany tu odbiornik to { $model }, więc to nic nie zrobi.

settings-radio-lime-tx-gain-low = Wzmocnienie nadawania to { $db } dB, na dole zakresu — kilka mikrowatów z płytki, co na mierniku mocy będzie wyglądać jak nic, cokolwiek jest za nią. To wartość domyślna, żeby uzbrojony nadajnik nie mógł zaskoczyć; podnieś ją przed kluczowaniem.

settings-radio-no-answer-yet = Czekam na komputer, do którego podłączone jest radio: te pola pytają o jego sprzęt i sieć, a on odpowiada po kolei.

settings-radio-elad-no-baud = radio nie ma ustawienia { $baud } bodów — zamiast tego zostanie użyte { $default }

settings-radio-elad-antenna-rx-only = Tylko RX

settings-radio-rx-only-n = Tylko RX{ $n }

settings-radio-ng-level = Poziom nG

settings-radio-ng-level-hint =
    nG dodaje dwa polecenia, których nie ma firmware 2.00x, i tylko tutaj można je ustawić: nG na żadne nie odpowiada i żadnego nie zapamiętuje, więc sdroxide wysyła je ponownie przy każdym otwarciu łącza.
    
    Głośność to poziom, który radio wysyła strumieniem USB. nG bierze ten dźwięk po VOL i AGC, więc to właściwe miejsce na poprawienie dekodera, który widzi za mało albo za dużo — a nie mikser komputera.
    
    Regulacja wzmocnienia to własne ustawienie AGC radia. Auto ustawia DIGI dla każdego trybu cyfrowego i włączone w pozostałych, czego wymagają notatki nG dla FT8: wzmocnienie trzyma się wtedy przez przerwy w nadawaniu drugiej stacji, zamiast się w nie podnosić.

settings-radio-ng-volume-hint = 0–31, jako `AG0nn;`. Poziom, który radio przesyła do komputera.

settings-radio-gain-control = Regulacja wzmocnienia

settings-radio-speaker = Głośnik

settings-radio-on-while-streaming = Włączony podczas przesyłania

settings-radio-ng-speaker-hint = Wyłączenie wyłącza własny głośnik radia podczas przesyłania (`UA2;`), więc dźwięk słychać tylko w sdroxide. 2.00x nie miał takiej formy.

settings-radio-ng-agc-auto = Auto (DIGI w trybach danych)

settings-radio-ng-agc-off = Wył.

settings-radio-ng-agc-on = Wł. (szybkie)

settings-radio-sound-card-note = Która karta dźwiękowa przenosi dźwięk tego radia, jest w zakładce **Audio**, razem z Twoimi głośnikami i mikrofonem — to ta sama para ustawień niezależnie od radia, na którym pracujesz, więc jest na jednej stronie.

settings-radio-no-control-cable-audio-page = To radio nie ma kabla sterującego — kluczuje się samo przez VOX, więc nie ma PTT do sterowania. Nadawanie to dźwięk do mikrofonu radia, dlatego dźwięk nadawania radia jest na stronie Audio, a nie tutaj.

settings-radio-sound-card-note-short = Która karta dźwiękowa przenosi dźwięk, jest w zakładce **Audio**.

settings-radio-control-link = Łącze sterujące

settings-radio-atsmini-host-hint =
    Serwer TCP ad hoc odbiornika: `atsmini.local` (mDNS) albo jego IP. W radiu Settings → TCP Port → Ad hoc, z Wi-Fi w trybie Connect, AP+Connect albo AP Only.
    
    `atsmini.local` wymaga na tym komputerze resolvera mDNS (Avahi/nss-mdns). Jeśli łącze sterujące nie wstaje, jego IP jest pokazywany na ekranie Wi-Fi radia — wpisz go zamiast tego.

settings-radio-atsmini-find-hint = Przeszukaj sieć tego komputera w poszukiwaniu portu sterującego odbiornika

settings-radio-tcp-port = Port TCP

settings-radio-tcp-port-hint = Firmware domyślnie używa 60000.

settings-radio-atsmini-receive-only = Tylko odbiór: Si4732 demoduluje sprzętowo, więc wybrany tu tryb jest wysyłany do radia, a wszystko inne — detekcja, dekodowanie, log — dzieje się na tym komputerze.

settings-radio-atsmini-tuning-note =
    Strojenie podąża za własnym cyklem pasm odbiornika, więc częstotliwość chwilę nie nadąża za przewijaniem — najbardziej, gdy przechodzi do innego pasma. Pozwól jej się ustalić przed dalszym przewijaniem, a zawsze trafi na częstotliwość, o którą prosiłeś.
    
    Krok strojenia odbiornika jest jego własny (regulacja STEP powyżej): zmiana drobniejsza niż ten krok zaokrągla się w radiu, a częstotliwość wraca do kroku, na którym naprawdę wylądowała.

settings-radio-live-controls = Regulacje na żywo

settings-radio-atsmini-vol = VOL

settings-radio-atsmini-step = STEP

settings-radio-atsmini-sent-at-once = Wysyłane do radia od razu. VOL to własna głośność odbiornika (jego gałka i Si4732), a nie suwak AF sdroxide.

settings-radio-refresh = Odśwież

settings-radio-read-99-slots = Odczytaj 99 miejsc z odbiornika

settings-radio-tune-radio-slot = Wystrój to radio na to miejsce

settings-radio-no-slots-stored = W odbiorniku nie ma zapisanych miejsc.

settings-radio-press-refresh-slots = Naciśnij Odśwież, żeby odczytać miejsca pamięci odbiornika.

settings-radio-icomnet-receive-hint = AF: radio demoduluje, a sdroxide pokazuje pasmo dźwięku. P.cz. 12 kHz: radio wysyła zamiast tego swoją częstotliwość pośrednią DRM, a demoduluje sdroxide, co daje jego własne filtry, redukcję szumów i dekodery na około ±12 kHz. Tak czy inaczej szeroki wodospad to własny skop radia — żaden Icom nie daje I/Q.

settings-radio-copy-icom-session-hint = Kopiuje ostatnią sesję tego radia — powitanie i zapis CI-V — do schowka (albo do pliku, w przeglądarce, która nie pozwala stronie kopiować), do zgłoszenia błędu. Tego radia, a nie stacji: przy dwóch Icomach w sieci każda karta odpowiada za swój adres.

settings-radio-copy-protocol-trace-hint = Kopiuje zapis protokołu z ostatniej sesji do schowka (albo do pliku, w przeglądarce, która nie pozwala stronie kopiować), do zgłoszenia błędu.

settings-radio-copy-trace-device-hint = Kopiuje zapis ostatniej sesji do schowka (albo do pliku, w przeglądarce, która nie pozwala stronie kopiować), do zgłoszenia błędu: każde polecenie wymienione z urządzeniem i pierwsze bajty strumienia próbek.

settings-radio-copy-trace-receiver-hint = Kopiuje zapis ostatniej sesji do schowka (albo do pliku, w przeglądarce, która nie pozwala stronie kopiować), do zgłoszenia błędu: każde polecenie wymienione z odbiornikiem i pierwsze bajty strumienia próbek.

settings-radio-pluto-choose-receiver = Wybierz swój odbiornik

settings-radio-dab-rate-hint = Wybierz 2,500 Msps, jeśli chcesz dekodować DAB/DAB+

settings-radio-rx888-dab-rate-hint = Wybierz 80,0 Msps i szerokość 2,500 MHz (1/32), jeśli chcesz dekodować DAB/DAB+

settings-radio-pluto-both-chains-hint = Żeby słuchać na obu antenach: dodaj drugie radio pod tym samym adresem i ustaw je na RX2. Oba radia mają tę samą częstotliwość.

settings-radio-duplex-tdd-hint =
    Czy AD9361 pracuje w obu kierunkach naraz (FDD, tak startuje Pluto i w tym sdroxide zawsze je zostawiał), czy w jednym naraz (TDD).
    
    Zostaw FDD, chyba że chcesz pinów PTT poniżej — to TDD je kluczuje i wyklucza Pełny dupleks powyżej. Działa po Zastosuj.
    
    PlutoSDR: pełny dupleks jest wyłączony — TDD włącza jeden kierunek naraz i to z tego kluczują piny nadawanie-odbiór GPO. Ustaw piny PTT na Wył. i dupleks na FDD, żeby słuchać podczas nadawania.

settings-radio-fm-mw-notch = Wycięcie FM/MW

settings-radio-fm-mw-notch-hint = Sprzętowe wycięcie na pasmach radiofonii FM (88–108 MHz) i fal średnich, gdy lokalny nadajnik przesterowuje wszystko inne. Działa od razu.

settings-radio-callsign-hint =
    Znak, z którym to radio nadaje, loguje i zgłasza spoty. Zostaw puste, żeby używać znaku stacji z karty Ogólne — domyślnie i właściwie dla stacji z jedną tożsamością.
    
    Ustaw w radiu, które jest kimś innym: znak CB w radiu 11 m, znak krótkofalarski w transceiverze KF, każde przy własnym. Znak z karty Ogólne zostaje zapasowym dla każdego radia, które go nie nadpisuje.
    
    Za to *raporty* odbioru mogą nadal być podpisywane numerem SWL z karty Spoty, czego to nie zmienia.
    
    Działa po Zastosuj.

settings-radio-swap-iq-own = Ten interfejs ma własne odwracanie I/Q w swojej sekcji niżej na tej stronie — użyj tamtego.

settings-radio-swap-iq-hint =
    Odwraca I/Q tego odbiornika przed demodulacją. Użyj, gdy I i Q odbiornika są zamienione, a SSB wychodzi na złej wstędze (LSB słychać jak USB), przy widmie odbitym względem częstotliwości.
    
    To cecha sprzętu, a nie tego, kto jest zalogowany.
    
    Działa po Zastosuj.

settings-radio-transmit-controls = Regulacje nadawania

settings-radio-hide-tx-all = ukryj je wszystkie (tryb SWL)

settings-radio-hide-tx-hint =
    Ukrywa każdą regulację nadawania *tego* radia — PTT, WOŁAJ CQ, poziom TX, WYŚLIJ, BEACON, wszystko — i zamienia krótkofalarskie dodatki paska (spoty, dyplomy) na nasłuchowe (ROZKŁAD i DZIENNIK SWL, dziennik odbiorów). Osobno dla każdego radia: dongle nasłuchowy na długim drucie może być w tym trybie, a transceiver obok zachowuje nadajnik.
    
    Sprzęt nadal może nadawać; to tylko ukrywa regulacje. `--swl` wymusza to dla każdego radia na czas uruchomienia.
    
    Działa po Zastosuj.

settings-radio-auto-mode = Tryb automatyczny

settings-radio-auto-stop-label = zatrzymaj po braku obsługi

settings-radio-auto-stop-hint-long =
    Jak długo bezobsługowy automat FT8/FT4/FT2 może działać bez działania operatora, zanim się rozbroi. Osobno dla każdego radia: jedno można zostawić na dłużej niż inne.
    
    W PlutoSDR sięga do sześciu godzin, a WYŁĄCZ całkowicie wyłącza zatrzymanie: tryb automatyczny działa wtedy, dopóki go nie zatrzymasz. Watchdog nadawania i blokada pasm nadal obowiązują.
    
    Działa po Zastosuj.

settings-radio-auto-stop-hint =
    Jak długo bezobsługowy automat FT8/FT4/FT2 może działać bez działania operatora, zanim się rozbroi. Osobno dla każdego radia: jedno można zostawić na dłużej niż inne.
    
    Celowo ograniczone do 45 minut — tryb automatyczny jest na wyjście do łazienki, a nie na zostawienie stacji, żeby sama pracowała w zawodach.
    
    Działa po Zastosuj.

settings-radio-smeter-calib = Kalibracja S-metra

settings-radio-hpsdr-diversity = Druga antena na ADC 2 (diversity)

settings-radio-hpsdr-diversity-hint = Przesyła dwa ADC płytki jako jedną zsynchronizowaną parę: pierwsza antena na ADC 1, druga na ADC 2. Cancel wytłumia lokalne źródło zakłóceń, Combine wypełnia zaniki. Wymaga płytki Protocol 2, której firmware ma Diversity (na przykład TRX-DUO od v0.7.0), i DDC 1. DDC 2 jest wtedy drugą anteną i nie może być osobnym radiem. Działa po Zastosuj.

## Etap 3: pozostałe okna, tryby i ustawienia

ui-theme-default = Domyślny

ui-theme-light = Jasny

ui-theme-high-contrast = Wysoki kontrast

ui-theme-green-phosphor = Zielony luminofor

ui-theme-amber-phosphor = Bursztynowy luminofor

ui-theme-teal-orange = Morski / pomarańczowy

ui-theme-rainbow = Tęcza

ui-theme-nord = Nord

ui-theme-nord-dark = Nord ciemny

ui-theme-gruvbox = Gruvbox

ui-theme-everforest = Everforest

ui-theme-solarized-dark = Solarized ciemny

ui-theme-solarized = Solarized

ui-theme-dracula = Dracula

ui-theme-catppuccin-mocha = Catppuccin mocha

ui-theme-catppuccin-latte = Catppuccin latte

ui-theme-modern-minimalist = Nowoczesny minimalistyczny

font-size-small = Mała

font-size-medium = Średnia

font-size-large = Duża

bandplan-kind-ham = Amatorskie

bandplan-kind-cw = CW

bandplan-kind-digi = Emisje cyfrowe

bandplan-kind-phone = Fonia

bandplan-kind-beacon = Radiolatarnie

bandplan-kind-broadcast = Radiofonia

bandplan-kind-am = AM / fale długie / średnie

bandplan-kind-cb = CB

speech-verbosity-terse = Zwięźle

speech-verbosity-normal = Normalnie

speech-verbosity-full = Pełnie

speech-freq-style-dial = Jak na wyświetlaczu (14 point 074)

speech-freq-style-digits = Każda cyfra osobno

speech-freq-style-full = Z jednostkami

speech-callsign-style-phonetic = Fonetycznie (kilo one alpha)

speech-callsign-style-letters = Litery (kay one ay)

speech-callsign-style-as-is = Tak jak zapisany

speech-title = Zapowiedzi głosowe

speech-enabled = Mów o zmianach w radiu
    .hint = Odczytuje, co się zmieniło, żeby można było obsługiwać radio bez patrzenia na nie

speech-voice = Głos

speech-voice-shipped = Głos dołączony do programu

speech-speed = Szybkość
    .hint = Głos sam rozciąga albo skraca swoje frazy, więc wysokość się nie zmienia. Powyżej mniej więcej 2× przestaje się skracać.

speech-volume = Głośność

speech-output = Wyjście

speech-detail = Szczegółowość

speech-duck = Przyciszaj odbiornik

speech-duck-while = Podczas mówienia

speech-test = Test

speech-what = Co zapowiadać

speech-cat-frequency = Częstotliwość

speech-cat-mode-band = Tryb i pasmo

speech-cat-vfo-split = VFO i split

speech-cat-agc-gain = AGC i wzmocnienie

speech-cat-levels = Wysterowanie, strojenie i mikrofon

speech-cat-ptt = Nadawanie i odbiór

speech-cat-rit-xit = RIT i XIT

speech-cat-memory-scan = Pamięci i skanowanie

speech-cat-band-edge = Wyjście poza pasmo amatorskie

speech-cat-notices = Ostrzeżenia i komunikaty

speech-cat-filters = Filtry, blokada szumów i redukcja szumów
    .hint = Domyślnie wyłączone: zmieniają się bez przerwy, gdy szuka się sygnału

speech-decoded = Zdekodowane wiadomości

speech-ft8-to-me = Wywołania FT8 do mnie

speech-ft8-cq = CQ w FT8, na które mógłbym odpowiedzieć
    .hint = W ruchliwy wieczór na dwudziestce to sto takich na minutę

speech-js8 = Wiadomości JS8 do mnie

speech-js8-allcall = Także JS8 @ALLCALL

speech-fsq = Wiadomości FSQ do mnie

speech-include-snr = Dołącz raport
    .hint = Tylko tam, gdzie wiadomość nie ma własnego — dekodowanie, które już podaje liczbę, nie dostaje jeszcze naszej

speech-ft8-qso = Moja własna wymiana FT8
    .hint = Co sekwencer zaraz wyśle i koniec łączności

speech-reading-text = Czytanie zdekodowanego tekstu na głos

speech-text-cw = CW

speech-text-rtty-psk = RTTY, PSK, Olivia, THOR, FSQ

speech-text-cw-locked = CW tylko gdy dekoder jest zsynchronizowany
    .hint = Czytanie wyjścia niezsynchronizowanego dekodera jest gorsze niż cisza

speech-text-note = Oba są domyślnie wyłączone. Dekoder daje tekst szybciej, niż mowa go czyta, więc to, co zbyt daleko zostanie za dźwiękiem na żywo, jest odrzucane, a nie kolejkowane.

speech-tuning-up = Strojenie

speech-swr-while-tuning = Odczytuj SWR, gdy TUNE jest wciśnięte

speech-swr-every = Co

speech-swr-summary = Po puszczeniu podaj najlepsze dopasowanie

speech-swr-alarm = Ostrzegaj o wysokim SWR przy każdym nadawaniu

speech-how-read = Jak co jest czytane

speech-frequencies = Częstotliwości

speech-callsigns = Znaki

speech-quiet-on-tx = Milcz podczas nadawania
    .hint = Mowa idzie do Twoich głośników, a więc do mikrofonu. Ostrzeżenia o wysokim SWR i tak przechodzą.

speech-device-note = Zapowiedzi grają na własnym urządzeniu dźwiękowym, więc nigdy nie są nagrywane ani wysyłane nikomu, kto słucha zdalnie. Klawisze do wypowiedzenia stanu, powtórzenia ostatniej zapowiedzi i przerwania w pół zdania są na karcie Sterowanie.

settings-waiting-station-s-network-configuration = Czekam na konfigurację sieci stacji…

settings-device-reports = jak podaje urządzenie

settings-transverters = Transwertery

settings-one-row-per-box-while = Jeden wiersz na urządzenie. Gdy częstotliwość jest w paśmie wiersza, radio jest nastrojone na częstotliwość + przesunięcie i obowiązuje zasada nadawania oraz limit wysterowania tego wiersza; poza wszystkimi wierszami radio pracuje na własnych pasmach. Wiersze są sprawdzane od góry do dołu.

settings-name = Nazwa

settings-band-low = Dół pasma

settings-band-high = Góra pasma

settings-offset = Przesunięcie

settings-transmit = Nadawanie

settings-max-drive = Maks. wysterowanie

settings-off-takes-transverter-out-line = Wył. wyłącza ten transwerter z toru bez utraty wiersza — pasmo wraca do tego, co radio osiąga samo.

settings-t-2-m = 2 m

settings-what-you-call-shown-log = Jak go nazywasz. Pokazywane w logu, gdy częstotliwość go wybiera.

settings-bottom-band-transverter-works-dial = Dół pasma, na którym pracuje ten transwerter, w częstotliwości strojenia. 144 dla 2 m.

settings-top-band-dial-148-2 = Góra pasma, w częstotliwości strojenia. 148 dla 2 m w Regionach 2 i 3, 146 w Regionie 1.

settings-remove = USUŃ

settings-add-transverter = DODAJ TRANSWERTER

settings-takes-effect-apply-reconnect-like = Działa po Zastosuj / połącz ponownie, tak jak przesunięcie konwertera powyżej.

settings-maximum-transmit-drive = Maksymalne wysterowanie nadajnika

settings-hard-limit-drive-tune-controls = Twardy limit, ponad który regulacji Wysterowanie i TUNE nie da się przesunąć, nakładany po kalibracji pasm poniżej, więc nic nie może podnieść wysterowania z powrotem ponad niego. Ustaw go tam, gdzie radio daje moc znamionową, a cała regulacja Wysterowanie stanie się użyteczna — w nadajniku, który sam moduluje swoje próbki (HPSDR, LimeSDR, PlutoSDR, HackRF), pełne wysterowanie to nadajnik otwarty na całość, co przy wzmacniaczu o dużym wzmocnieniu jest daleko ponad to, na co są przewidziane jego stopnie końcowe. Wył. oznacza, że regulacje sięgają pełnego wysterowania.

settings-limit-drive = Ogranicz wysterowanie do

settings-per-cent-full-drive-key = Procent pełnego wysterowania. Kluczuj radio na sztuczne obciążenie i zmniejszaj to, aż miernik pokaże moc, na jaką jest przewidziany wzmacniacz.

settings-applies-immediately-every-band-tune = Działa od razu, na każdym paśmie i także dla TUNE.

settings-transmit-drive-band = Wysterowanie nadajnika według pasma

settings-every-amplifier-has-different-gain = Każdy wzmacniacz ma inne wzmocnienie na każdym paśmie, więc jedno ustawienie Wysterowania daje na każdym inną moc. Zmierz moc wyjściową na każdym paśmie, a potem przytnij pasma, które wychodzą za wysoko, aż wszystkie się zgadzają: ustaw Wysterowanie dla pasma, które potrzebuje najwięcej (zwykle najwyższego), a pozostałe zejdź do niego. Decybele mocy wyjściowej, stosowane tak samo do fonii, emisji cyfrowych i TUNE. Zero wszędzie — domyślnie — niczego nie zmienia.

settings-other = Inne

settings-clear-all = WYCZYŚĆ WSZYSTKO

settings-back-no-calibration-drive-setting = Powrót do braku kalibracji: ustawienie Wysterowania sięga w całości na każdym paśmie.

settings-applies-immediately-band-you-would = Działa od razu, dla pasma, na którym nadawałbyś — za transwerterem to pasmo na częstotliwości strojenia, a własny limit wysterowania transwertera i tak wygrywa z wszystkim, co ustawisz tutaj.

settings-settings = Ustawienia

settings-enter-server-s-address-first = najpierw wpisz adres serwera

settings-enter-receiver-s-address-first = najpierw wpisz adres odbiornika albo wybierz go z Publicznych SDR

settings-no-radio-selected-press-discover = nie wybrano radia — naciśnij Wykryj albo wpisz adres

settings-enter-radio-s-address-first = najpierw wpisz adres radia

settings-general = Ogólne

settings-radio = Radio

settings-ui = Wygląd

settings-alerts = Alarmy

settings-controls = Sterowanie

settings-spots = Spoty

settings-freedv = FreeDV

settings-uploads = Wysyłanie

settings-winlink = Winlink

settings-servers = Serwery

settings-t-r-switch = Przełącznik T/R

settings-tle = TLE

settings-profiles = Profile

settings-station = Stacja

settings-enter-digital-mode-ft8-sstv = Wejdź raz w tryb cyfrowy (FT8 / SSTV / …), żeby wczytać zapisane wartości.

settings-callsign = Znak

settings-grid-square = Lokator

settings-iaru-region = Region IARU

settings-which-radio-interface-server-uses = Interfejs radia, którego używa serwer, ustawia się na komputerze, na którym serwer działa.

settings-waiting-machine-radio-attached-interface = Czekam na komputer, do którego jest podłączone radio. Ustawienia jego interfejsu są poniżej i w międzyczasie można je zmieniać stąd.

settings-converter = Konwerter

settings-manual-type-offset-below = Ręcznie — wpisz przesunięcie poniżej

settings-what-box-reads-when-offset = Co pokazuje to pole, gdy przesunięcie nie jest jednym z gotowych. Ustawia się je, wpisując w pole Przesunięcie poniżej; tutaj nie ma czego wybierać.

settings-frequency-converter-front-receiver-pick = Konwerter częstotliwości przed odbiornikiem. Wybierz go albo wpisz przesunięcie obok.

settings-how-far-converter-moves-signal =
    O ile konwerter przesuwa sygnał w drodze do odbiornika, w Hz — ta sama liczba i znak, które podaje dokumentacja każdego konwertera i każdy inny program SDR. Radio ląduje na częstotliwości + przesunięcie: dodatnie dla upkonwertera (Ham It Up to 125000000), ujemne dla wszystkiego, co sprowadza pasmo w dół do p.cz. — konwertera LNB satelity albo transwertera 2 m na p.cz. 28 MHz, co daje -116000000 (28 − 144). 0 = brak konwertera.

    Przeciągnij, żeby dostroić o herc naraz — tego chce konwerter, którego oscylator jest lekko odstrojony.

    To tor odbiorczy. To, co jest w torze nadawczym, to wiersz poniżej.

    Działa po Zastosuj.

settings-what-transmit-line-while-converter =
    Co jest w torze nadawczym, gdy konwerter jest ustawiony.

    Wył. przy konwersji: nic nie jest nadawane — bezpieczne ustawienie domyślne i właściwe dla akcesorium tylko do odbioru.

    Przez ten sam konwerter: jedno urządzenie przetwarza w obie strony, transwerter. Nadawanie bierze przesunięcie powyżej i podąża za nim przy dostrajaniu.

    Własne przesunięcie: tor nadawczy jest inny niż odbiorczy. Zero to typowy przypadek — konwerter (LNB, Ham It Up) na odbiorze, a nadajnik na własnej antenie, czyli stacja QO-100.

    Sprawdzanie pasm amatorskich nadal obowiązuje, na częstotliwości, na której nadajesz.

    Działa po Zastosuj.

settings-how-far-transmit-line-moves =
    O ile tor nadawczy przesuwa sygnał, w Hz, z tą samą zasadą znaku co przesunięcie odbioru: radio nadaje na częstotliwości + przesunięcie.

    0 = nadajnik jest podłączony do własnej anteny i pracuje na częstotliwości, którą pokazuje skala — uplink 2,4 GHz stacji QO-100.

    Konwerter nadawczy, który przenosi p.cz. *w górę*, to liczba ujemna: radio pracuje poniżej częstotliwości strojenia.

settings-which-frequencies-radio-receives-mhz =
    Jakie częstotliwości to radio odbiera, w MHz: 144-146, 430-440. Zostaw puste, żeby użyć tego, co urządzenie podaje o sobie.

    Przyciski pasm poza zakresem są wyszarzone i częstotliwość tam nie pójdzie.

    To częstotliwości strojenia. Przy ustawionym konwerterze podaj pasmo, które stroisz — 144-148 dla transwertera 2 m — a nie p.cz., na której naprawdę jest radio.

    Działa po Zastosuj.

settings-which-frequencies-radio-transmits-mhz =
    Na jakich częstotliwościach to radio nadaje, w MHz: 144-146, 430-440. Zostaw puste, żeby użyć tego, co podaje urządzenie — a jeśli nic nie podaje, sterownikowi wierzy się na słowo i każda częstotliwość jest dozwolona.

    Częstotliwości strojenia, jak zakres odbioru powyżej.

    To limit, który sam ustawiasz, a nie licencja: nadawanie poza pasmami amatorskimi jest i tak odrzucane, chyba że wyłączyłeś to w config.toml. Nie daje też nadajnika urządzeniu tylko do odbioru.

    Działa po Zastosuj.

settings-antenna = Antena jest

settings-where-radio-listens-station-antenna =
    Skąd to radio słucha.

    Na stacji: antena jest Twoja, więc Twój lokator mówi, gdzie jest. Domyślnie i właściwie dla wszystkiego w shacku.

    Gdzie indziej: odbiornik internetowy albo Twój własny postawiony na wzgórzu. To, co słyszy, jest zgłaszane do PSK Reporter, WSPRnet i FreeDV Reporter z lokatora obok, nigdy z Twojego — i ADS-B też umieszcza samoloty względem niego.

    Wybranie odbiornika w „Publicznych SDR” wypełnia to za Ciebie.

    Działa po Zastosuj.

settings-receiver-s-maidenhead-locator-jn88ec =
    Lokator Maidenhead odbiornika — JN88ec, DO30db. Cztery albo sześć znaków.

    Zostaw puste, jeśli nie wiesz, gdzie jest odbiornik: wtedy nic nie jest zgłaszane, co jest jedyną uczciwą odpowiedzią. Zgłaszanie z Twojego kwadratu umieściłoby czyjś odbiór na złym kontynencie.

    Dodatkowo do cal_offset_db w config.toml, które jest jedną liczbą dla całej stacji.

settings-antenna-somewhere-else-no-locator = Antena jest gdzie indziej, a lokator nie jest ustawiony, więc nic, co słyszy to radio, nie jest zgłaszane do PSK Reporter, WSPRnet ani FreeDV Reporter. Wpisz powyżej lokator odbiornika, żeby zgłaszać z niego.

settings-ranges-are-mhz-low-high = Zakresy są w MHz, od-do, oddzielone przecinkami: 144-146, 430-440 — czyli 144000000-146000000 Hz i 430000000-440000000 Hz. To częstotliwości strojenia: przesunięcie konwertera ich nie przesuwa. Przesunięcie konwertera powyżej to pole w hercach. Zostaw zakres pusty, żeby użyć tego, co urządzenie podaje o sobie; urządzeniu, które nic nie podaje, wierzy się na słowo.

settings-careful-rtl-sdr-blog-v4 = Uwaga na RTL-SDR: Blog V4 sam konwertuje w górę poniżej 28,8 MHz, więc ujemne przesunięcie, które sprowadza tam sprzęt, przesuwa dwa razy.

settings-pick-radio-interface-above-configuration = Wybierz interfejs radia powyżej (ta konfiguracja używała usuniętego trybu automatycznego wykrywania).

settings-configuration-used-removed-auto-detect = Ta konfiguracja używała usuniętego trybu automatycznego wykrywania. Wybierz interfejs powyżej, gdy odpowie komputer, do którego jest podłączone radio.

settings-apply-reconnect = Zastosuj / połącz ponownie

settings-switch-interface-now-no-restart = Przełącz teraz na ten interfejs — bez ponownego uruchamiania

settings-switch-server-s-radio-interface = Przełącz teraz radio serwera na ten interfejs — bez ponownego uruchamiania. Stary dalej działa, jeśli nowego nie da się otworzyć.

settings-switches-live-radio-without-restarting = Przełącza działające radio bez ponownego uruchamiania.

settings-everything-above-server-s-own = Wszystko powyżej to własna konfiguracja serwera i tam są zapisywane zmiany. Większość ustawień działa w chwili zmiany; te ustalane przy otwieraniu urządzenia — częstotliwość próbkowania, adres, sam interfejs — wymagają tego przycisku.

settings-dx-cluster-telnet = DX cluster (telnet)

settings-enabled = Włączone

settings-host = Host

settings-port = Port

settings-login-call = Znak do logowania

settings-commands = Polecenia

settings-one-per-line-e-g = jedno w wierszu, np. SET/FT8

settings-one-per-line-e-g-2 = jedno w wierszu, np. set/filter cont=eu

settings-sent-after-login-place-narrow = Wysyłane po zalogowaniu. Miejsce, żeby zawęzić strumień — bez filtra to każdy skimmer na Ziemi.

settings-rbn-paths-are-placed-country = Ścieżki RBN są umieszczane od środków krajów, a nie od lokatorów — dokładnie dla małego kraju, a daleko obok dla dużego. To osobna warstwa na mapie propagacji i można ją tam wyłączyć.

settings-pota-sota-psk-reporter = POTA / SOTA / PSK Reporter

settings-pota-activator-spots = Spoty aktywatorów POTA

settings-sota-spots = Spoty SOTA

settings-psk-reporter-current-band = PSK Reporter (bieżące pasmo)

settings-upload-my-ft8-ft4-ft2 = Wysyłaj moje dekodowania FT8/FT4/FT2/JS8

settings-antenna-2 = Antena

settings-collector = Kolektor

settings-t-4739-live-collector-14739-test = 4739 to kolektor produkcyjny, 14739 testowy

settings-max-age-s = Maks. wiek (s)

settings-wsprnet = WSPRnet

settings-upload-my-wspr-decodes = Wysyłaj moje dekodowania WSPR

settings-send-every-wspr-reception-wsprnet = Wysyłaj każdy odbiór WSPR do wsprnet.org. Domyślnie włączone: nic nie nadaje, a zgłaszanie tego, co słyszysz, sprawia, że odbiornik WSPR jest częścią sieci, a nie prywatną ciekawostką. Szczelina, w której nic nie zdekodowano, też jest zgłaszana — tak sieć odróżnia zamknięte pasmo od wyłączonego odbiornika.

settings-download-who-heard-me = Pobieraj, kto mnie słyszał

settings-ask-wsprnet-org-which-stations = Pytaj wsprnet.org, które stacje zdekodowały tę. WSPR nie ma żadnego potwierdzenia, więc to jedyny sposób, żeby nadająca radiolatarnia dowiedziała się czegokolwiek o swoim zasięgu.

settings-ask-every = Pytaj co

settings-looking-back = wstecz

settings-apply = {" "}ZASTOSUJ{" "}

settings-persist-re-connect-feeds = Zapisz i połącz (ponownie) strumienie

settings-broadcast-stations = Stacje radiofoniczne

settings-winlink-account = Konto Winlink

settings-password = Hasło

settings-winlink-account-password-not-gateway = Hasło do konta Winlink, a nie hasło bramki. Wielkość liter ma znaczenie — wpisz je dokładnie tak, jak zostało wydane.

settings-locator = Lokator

settings-how-connect = Jak się łączyć

settings-route = Droga

settings-internet = Internet

settings-forward-cms-over-internet = Przekazuj przez CMS przez internet

settings-call-rms-gateway-air-radio = Wołaj bramkę RMS na antenie. Radio musi być w PACKET albo PACKET-HF.

settings-gateway = Bramka

settings-via = Przez

settings-digipeaters-order-separated-spaces-usually = Digipeatery, po kolei, oddzielone spacjami. Zwykle puste — bramkę, którą słyszysz bezpośrednio, należy wołać bezpośrednio.

settings-speed = Szybkość

settings-most-rms-gateways-answer-1200 = Większość bramek RMS odpowiada na 1200. Wołanie bramki 1200 na 9600 brzmi dokładnie jak bramka wyłączona z eteru, więc ustaw to według tego, co publikuje właściciel bramki, a nie na zgadywanie. 9600 wymaga też portu danych radia po obu stronach. 300 to KF.

settings-frequency = Częstotliwość

settings-clear = WYCZYŚĆ

settings-zero-leaves-dial-alone-which = Zero zostawia częstotliwość w spokoju, czego chcesz, gdy stoisz na jednym kanale. Każda inna wartość stroi radio przy rozpoczęciu sesji.

settings-my-gateways = Moje bramki

settings-winlink-s-published-gateway-list = Publikowana lista bramek Winlink wymaga klucza API, którego sdroxide nie ma, więc prowadź własną. Dwie czy trzy bramki osiągalne z jednego miejsca poznaje się próbując i rzadko się zmieniają.

settings-use-2 = UŻYJ

settings-call-one-next-connect = Wołaj tę przy następnym połączeniu

settings-current-dial = bieżąca częstotliwość

settings-forget = ZAPOMNIJ

settings-forget-gateway = Zapomnij tę bramkę

settings-add-gateway = + DODAJ BRAMKĘ

settings-save-gateway-above-list = Zapisz bramkę powyżej na liście

settings-internet-gateway = Bramka internetowa

settings-cms-address = Adres CMS

settings-client-name = Nazwa klienta

settings-winlink-s-production-servers-only = Serwery produkcyjne Winlink przyjmują tylko znane nazwy klientów, a na nieznaną odpowiadają „Unknown client types are not allowed on production servers”. Dopóki sdroxide nie jest zarejestrowany w Winlink Development Team, połączenie wymaga nazwy, którą rozpoznają.

settings-automatic-connection = Automatyczne połączenie

settings-connect-timer = Łącz według zegara

settings-every = Co

settings-persist-winlink-account = Zapisz konto Winlink

settings-callsign-lookup = Wyszukiwanie znaku

settings-provider = Dostawca

settings-auto-fill-name-qth-grid = Uzupełniaj imię/QTH/lokator po kliknięciu spotu i przy QSO

settings-choose-provider-enter-login = Wybierz dostawcę, żeby wpisać jego login.

settings-qrz-user = Użytkownik QRZ

settings-qrz-pass = Hasło QRZ

settings-hamqth-user = Użytkownik HamQTH

settings-hamqth-pass = Hasło HamQTH

settings-one-hamqth-account-does-both = Jedno konto HamQTH robi oba — tego loginu używa karta wysyłania do HamQTH.

settings-upload = Wysyłanie

settings-auto-upload-each-new-qso = Wysyłaj automatycznie każde nowe QSO

settings-master-switch-which-services-qso = Główny wyłącznik. Do których serwisów trafia QSO, ustawia się na każdej karcie poniżej.

settings-turn-auto-upload-each-new = Najpierw włącz powyżej „Wysyłaj automatycznie każde nowe QSO” — serwis zaznaczony tutaj nie dostaje niczego, dopóki to nie jest włączone.

settings-auto-upload-off-above-so = Automatyczne wysyłanie jest powyżej wyłączone, więc zaznaczenia serwisów są nieaktywne i nic nie jest jeszcze wysyłane automatycznie — przycisk UP przy każdym QSO w dzienniku nadal działa.

settings-qrz-log-key = Klucz logu QRZ

settings-qrz-logbook-api-key-your = Klucz API dziennika QRZ z ustawień Twojego dziennika QRZ — nie login do wyszukiwania XML.

settings-eqsl-user = Użytkownik eQSL

settings-eqsl-pass = Hasło eQSL

settings-eqsl-qth = QTH w eQSL

settings-same-login-hamqth-callsign-lookup = Ten sam login co przy wyszukiwaniu znaku w HamQTH — wypełnienie jednego wypełnia oba.

settings-club-log-email = E-mail Club Log

settings-club-log-pass = Hasło Club Log

settings-club-log-key = Klucz Club Log

settings-wrl-api-key = Klucz API WRL

settings-developer-api-key-world-radio = Klucz API dewelopera z World Radio League → Integrations → Developer API. Jest pokazywany raz, przy generowaniu, więc wtedy go skopiuj. Łączności trafiają do Twojego domyślnego dziennika — ustaw go w WRL, jeśli masz więcej niż jeden.

settings-confirmations-download = Potwierdzenia (pobieranie)

settings-lotw-user = Użytkownik LoTW

settings-lotw-pass = Hasło LoTW

settings-lotw-upload-uses-tqsl-export = Wysyłanie do LoTW używa TQSL — wyeksportuj ADIF z dziennika i podpisz go. Potwierdzenia LoTW/eQSL są pobierane tutaj, żeby oznaczać zrobione i potwierdzone.

settings-sync-confirmations = SYNCHRONIZUJ POTWIERDZENIA

settings-fetching-subscriptions = Pobieram subskrypcje…

    Żeby znów używać go samodzielnie, wyczyść pole Odbiornik panadaptera na stronie tamtego radia.

settings-panadapter = Panadapter

settings-give-radio-wideband-panadapter-borrowing = Daj temu radiu szerokopasmowy panadapter, pożyczając odbiornik innego radia — SDR na tej samej antenie albo zasilany z wyjścia p.cz. tego radia. Widmo, wodospad, odbiornik pomocniczy, tryby cyfrowe i skimmer pochodzą z tamtego odbiornika; częstotliwość, tryb, filtr i nadajnik zostają tutaj.

settings-receiver = Odbiornik

settings-none = Brak

    Działa po Zastosuj.

settings-connected = Podłączony do

    To nie jest pole Konwerter powyżej, które przestraja radio, ani przesunięcie środka I/Q z karty CAT, które dotyczy własnej karty dźwiękowej tego radia. Nic wpisanego tutaj nie jest nigdy wysyłane do żadnego z radiów.

    Działa po Zastosuj.

settings-follow-dial = Podążaj za częstotliwością

settings-keep-receiver-radio-s-dial = Trzymaj odbiornik na częstotliwości tego radia i przesuwaj częstotliwość, gdy stroisz na panadapterze. Wył. zostawia odbiornik tam, gdzie jest — stała obserwacja jednego wycinka, podczas gdy radio idzie gdzie indziej.

settings-invert-spectrum = Odwróć widmo

settings-mirror-receiver-s-span-about = Odbij zakres odbiornika względem jego środka, dla odczepu, którego oscylator jest powyżej sygnału i oddaje pasmo odwrócone. Zostaw wyłączone, chyba że wodospad wypełnia się sygnałami, które wszystkie są po złej stronie częstotliwości.

settings-mute-transmit = Wycisz przy nadawaniu

settings-silence-receive-audio-while-radio = Wycisz dźwięk odbioru, gdy to radio nadaje. Domyślnie włączone: przy odbiorniku na tej samej antenie albo na p.cz. tego radia to, co słyszy podczas relacji, to Twój własny nadajnik. Relacje kluczowane w samym radiu — PTT mikrofonu, przełącznik nożny, MOX — też się liczą, gdy tylko łącze CAT powie, że radio przeszło na nadawanie.

settings-blank-transmit = Wygaś przy nadawaniu

settings-stop-panadapter-waterfall-while-radio = Zatrzymaj panadapter i wodospad, gdy to radio nadaje. Domyślnie włączone: nadajnik namalowany przez cały zakres wymazuje pasmo za sobą. Wyłącz, żeby oglądać pasmo — albo własny sygnał — przez relację, co warto mieć przy odbiorniku na osobnej antenie. Dotyczy relacji kluczowanych przez sdroxide: relacja kluczowana w radiu jest odbierana w całości, więc obraz biegnie dalej niezależnie od tego ustawienia.

settings-per-mode-offsets-radio-whose = Przesunięcia dla poszczególnych trybów, dla radia, którego p.cz. zmienia się z trybem. Tryb zostawiony pusty używa przesunięcia powyżej.

settings-computer = Na tym komputerze

settings-add-radio-computer = Dodaj radio na tym komputerze

settings-switch-radio-dialog-follows-drag = Przełącz na to radio (okno idzie za nim). Przeciągnij, żeby przesunąć je wzdłuż paska.

settings-tx = ● TX

settings-mute-radio-s-audio = Wycisz dźwięk tego radia

settings-transverters-full = { $max } to najwięcej, ile mieści ta tabela

settings-dialling = Łączę z { $url }…

settings-region-note = Gdzie jest stacja. Ustawia każdy plan pasma: granice pasm, podzakresy CW / danych / fonii na pasku wodospadu, gdzie słuchają skimmery, proponowane częstotliwości wywoławcze i co jest poza pasmem przy nadawaniu. W Regionie { $region } 70 cm to { $region ->
        [1] 430–440 MHz — więc 446 jest poza pasmem, a 40 m kończy się na 7.200
        [2] 420–450 MHz, a 40 m sięga do 7.300
       *[3] 430–450 MHz, a 80 m kończy się na 3.900
    }. Działa od razu i dotyczy każdego radia na tej stacji.

settings-gateway-via = { " " }przez { $via }

settings-auto-upload-to = Wysyłaj automatycznie każde nowe QSO do { $service }

settings-panadapter-of = To radio jest panadapterem dla { $radio }

settings-on-station = Na { $station }

settings-add-radio-on-station = Dodaj radio na { $station } — stacja od razu je udostępnia

settings-panadapter-receiver-for = Odbiornik panadaptera dla { $radio }

settings-hang-up-stays-on = Rozłącz. Radio zostaje na { $station }.

settings-locator-hint = lokator

settings-alerts-audible-alerts = Alarmy dźwiękowe

settings-alerts-sound-alarm-when-decode-matters = Dawaj sygnał, gdy dekodowanie jest ważne

settings-alerts-plays-over-own-audio-output = Gra na własnym wyjściu dźwięku, więc słychać go nawet wtedy, gdy pasmo leci w innym głośniku niż ten ekran.

settings-alerts-volume = Głośność

settings-alerts-output = Wyjście

settings-alerts-test = Test

settings-alerts-what-sound = Na co dawać sygnał

settings-alerts-each-station-quiet-while-after = Każda stacja milknie na chwilę po alarmie, żeby ruchliwe pasmo nie dzwoniło w każdej szczelinie. Głos oraz Ton + głos czyta głos zapowiedzi — włącz go w Ustawienia → Wygląd.

settings-amp-amplifier = Wzmacniacz

settings-amp-waiting-station-s-amplifier-configuration = Czekam na konfigurację wzmacniacza stacji…

settings-amp-hobbypcb-hardrock-500-hardrock-50 = HobbyPCB Hardrock-500 albo Hardrock-50 na jego porcie szeregowym USB. SDRoxide odczytuje jego mierniki, przełącza pasmo, tryb i antenę oraz obsługuje jego tuner z okna AMP. Wzmacniacz dalej jest kluczowany linią PTT radia, jak wcześniej.

settings-amp-enable = Włącz

settings-amp-model = Model

settings-amp-untested-panel-has-only-been = Nieprzetestowane: ten panel był testowany tylko z Hardrock-500. Zakresy mierników dla tego modelu są przeskalowane z Hardrock-500 i mogą być błędne. Patrz na wyświetlacz samego wzmacniacza.

settings-amp-port = Port

settings-amp-choose = — wybierz —

settings-amp-baud = Szybkość (baud)

settings-amp-must-match-amplifier-s-menu = Musi się zgadzać z menu wzmacniacza. Własny panel sterowania HobbyPCB wymaga 115200.

settings-amp-follow-radio-s-band = Podążaj za pasmem radia

settings-amp-sends-transmit-frequency-amplifier-every = Wysyła częstotliwość nadawania do wzmacniacza przy każdej zmianie pasma, więc jego filtry podążają za radiem bez własnego kabla CAT. Nigdy nie jest wysyłane podczas nadawania.

settings-amp-show-power-swr-tx-meter = Pokazuj jego moc i SWR na mierniku TX

settings-amp-only-where-radio-does-not = Tylko tam, gdzie radio samo ich nie mierzy, i tylko gdy wzmacniacz jest w torze.

settings-amp-off = Wył.

settings-amp-connecting = Łączę…

settings-amp-status = Stan

settings-amp-apply = {" "}ZASTOSUJ{" "}

settings-amp-save-re-open-amplifier-s = Zapisz i otwórz (ponownie) port wzmacniacza

settings-controls-keyboard = Klawiatura

settings-controls-click-shortcut-rebind-then-press = Kliknij skrót, żeby go zmienić, a potem naciśnij kombinację klawiszy (Esc anuluje). Skróty są ignorowane podczas pisania w polu tekstowym.

settings-controls-shortcut = Skrót

settings-controls-does = Działanie

settings-controls-step-mode = Krok / tryb

settings-controls-accel = Przysp.

settings-controls-on = Wł.

settings-controls-press-key = naciśnij klawisz…

settings-controls-remove-binding = Usuń ten skrót

settings-controls-add-shortcut = + Dodaj skrót

settings-controls-restore-defaults = Przywróć domyślne

settings-controls-bind-hold-talk-space = Przypisz nadawanie z przytrzymaniem do spacji

settings-controls-hold-space-transmit-releasing-losing = Przytrzymaj spację, żeby nadawać; puszczenie jej — albo utrata fokusu okna — kończy nadawanie

settings-controls-unkey-held-ptt-after = Zwolnij przytrzymane PTT po

settings-controls-backstop-against-stuck-key-controller = Zabezpieczenie przed zaciętym klawiszem albo kontrolerem, który przestał się zgłaszać. 0 wyłącza.

settings-controls-panadapter-mouse = Mysz na panadapterze

settings-controls-wheel = Kółko

settings-controls-wheel-shift = Kółko + Shift

settings-controls-tune-step = Krok strojenia

settings-controls-zoom-rate = Szybkość powiększania

settings-controls-click-tune-rounding = Zaokrąglanie przy strojeniu kliknięciem

settings-controls-invert-wheel-direction = Odwróć kierunek kółka

settings-controls-left-drag-tunes-well-pans = Przeciąganie lewym przyciskiem stroi, a nie tylko przesuwa

settings-controls-off-makes-left-drag-pan = Wył. sprawia, że przeciąganie lewym przyciskiem tylko przesuwa widok, jak prawym.

settings-controls-scroll-digit-frequency-readout-tune = Kręć kółkiem nad cyfrą częstotliwości, żeby ją stroić

settings-controls-both-wheel-actions-are-tune = Obie akcje kółka to Strojenie — nie zostaje żaden sposób na powiększanie.

settings-controls-restore-mouse-defaults = Przywróć domyślne ustawienia myszy

settings-controls-mouse-buttons = Przyciski myszy

settings-controls-left-right-buttons-are-reserved = Lewy i prawy przycisk są zarezerwowane do strojenia i przesuwania; środkowy i dodatkowe są wolne. Boczny przycisk przytrzymany jako PTT działa jak przełącznik nożny.

settings-controls-add-mouse-button = + Dodaj przycisk myszy

settings-controls-f1-always-opens-manual-even = F1 zawsze otwiera tę instrukcję, nawet podczas pisania, więc nie da się go zmienić.

settings-controls-midi-controller = Kontroler MIDI

settings-controls-midi-controllers-need-native-app = Kontrolery MIDI wymagają programu na komputerze — klient w przeglądarce nie ma dostępu do MIDI.

settings-controls-any-class-compliant-midi-surface = Działa każda powierzchnia MIDI zgodna z klasą: kółko jog kontrolera DJ-skiego to świetna gałka VFO, jego pady to PTT i przyciski pasm, a suwaki to regulacje wzmocnienia.

settings-controls-enable = Włącz

settings-controls-controller = Kontroler

settings-controls-feedback = Zwrotnie do

settings-controls-rescan-ports = Wyszukaj porty ponownie

settings-controls-not-connected = Nie połączono.

settings-controls-move-control-see-here = Rusz regulacją, żeby ją tu zobaczyć.

settings-controls-control = Regulacja

settings-controls-reads = Odczytywana jako

settings-controls-led = LED

settings-controls-move = rusz nią…

settings-controls-click-then-move-control-you = Kliknij, a potem rusz regulacją, którą chcesz przypisać

settings-controls-speed-sensitivity-spin-faster-tune = Czułość na szybkość: kręć szybciej, żeby stroić szybciej

settings-controls-send-current-value-back-light = Odsyłaj bieżącą wartość, żeby zapalić LED albo przesunąć suwak

settings-controls-add-midi-control = + Dodaj regulację MIDI

settings-controls-clear-all = Wyczyść wszystko

settings-controls-endless-jog-encoders-send-relative = Enkodery bez końca (jog) wysyłają krok względny, a nie położenie, w jednym z trzech kodowań, które przy małych ruchach wyglądają podobnie. LEARN zgaduje z obrotu w prawo; jeśli gałka potem stroi w złą stronę, zaznacz „rev”.

settings-controls-none = — brak —

settings-net-operator = Operator

settings-net-callsign-grid-are-set-general = Znak i lokator ustawia się na karcie Ogólne.

settings-net-set-your-callsign-grid-general = ⚠ Ustaw swój znak i lokator na karcie Ogólne.

settings-net-freedv-reporter = FreeDV Reporter

settings-net-enable = Włącz

settings-net-connects-whenever-enabled-your-station = Łączy się zawsze, gdy jest włączone. Twoja stacja jest pokazywana innym tylko wtedy, gdy radio jest w RADE — w każdym innym trybie zostajesz połączony, ale ukryty.

settings-net-station = Stacja

settings-net-message = Wiadomość

settings-net-receive-only-i-cannot-transmit = Tylko odbiór (nie mogę nadawać)

settings-net-server = Serwer

settings-net-host = Host

settings-net-port = Port

settings-net-tls-wss = TLS (wss://)

settings-net-not-yet-implemented-freedv-gui = Jeszcze nie zrobione — FreeDV GUI też używa zwykłego ws://.

settings-net-reporting = Zgłaszanie

settings-net-report-stations-i-decode = Zgłaszaj stacje, które dekoduję

settings-net-sends-rx-report-each-callsign = Wysyła rx_report dla każdego znaku odzyskanego z ramki końca relacji RADE.

settings-net-show-other-reporter-stations-spots = Pokazuj inne stacje z Reportera jako spoty

settings-net-adds-them-panadapter-overlay-world = Dodaje je do nakładki panadaptera, mapy świata i okna SPOTY pod filtrem FREEDV.

settings-net-set-your-callsign-grid-general-2 = ⚠ Ustaw swój znak i lokator na karcie Ogólne. Bez obu połączenie jest tylko do podglądu: zobaczysz inne stacje, ale sam się nie pojawisz.

settings-net-apply = {" "}ZASTOSUJ{" "}

settings-net-persist-re-connect = Zapisz i połącz (ponownie)

settings-net-season = Sezon

settings-net-downloading = pobieram…

settings-net-using-built-copy = używam wbudowanej kopii

settings-net-your-own-stations-corrections-go = Twoje własne stacje i poprawki idą do tego pliku. sdroxide nigdy go nie zapisuje, a wpis tutaj zastępuje wpis z rozkładu o tej samej nazwie i częstotliwości.

settings-net-reload = Wczytaj ponownie

settings-net-re-read-your-station-file = Wczytaj ponownie plik stacji po jego edycji

settings-net-broadcast-stations-labelled-waterfall-come = Stacje radiofoniczne opisane na wodospadzie pochodzą z listy wbudowanej w tę wersję. Ich edycja wymaga programu na komputerze.

settings-net-ask-service-whether-these-credentials = Zapytaj serwis, czy te dane logowania działają. Najpierw stosuje ustawienia powyżej i niczego nie loguje: tylko czyta.

settings-net-checking = sprawdzam…

settings-amp-connected-to = Połączono z { $model }

settings-controls-last-midi = Ostatnia wiadomość: { $message }  wartość { $value }

settings-net-call-grid-set-on-general = { $call } / { $grid } — ustawione na karcie Ogólne

settings-net-reporting-as = Zgłaszam jako { $call } / { $grid } — SDRoxide { $version }

settings-net-schedule-download-failed = ⚠ Pobieranie nie powiodło się: { $error }. Używam wbudowanego rozkładu.

settings-net-test-service = Testuj { $service }

settings-transmit-off-while-converter-set = Nadawanie jest wyłączone, gdy ustawiony jest konwerter — podaj powyżej, co jest w torze nadawczym, żeby je z powrotem włączyć.

settings-transmit-goes-through-same-converter = Nadawanie idzie przez ten sam konwerter, więc radio pracuje z tym samym przesunięciem od częstotliwości strojenia w obu kierunkach.

settings-transmit-not-converted-radio-transmits = Nadawanie nie jest konwertowane: radio nadaje na częstotliwości, którą pokazuje skala, a odbiór przychodzi przez konwerter.

settings-transmit-takes-own-offset-separate = Nadawanie ma własne przesunięcie, oddzielne od odbiorczego.

settings-no-enabled-subscriptions-update = Brak włączonych subskrypcji do aktualizacji.

settings-add-radio-here-station-you = Dodaj radio — tutaj albo na stacji, z którą jesteś połączony

settings-picup-received-pictures-ftp = Odebrane obrazki → FTP

settings-picup-uploads-every-received-sstv-picture = Wysyła każdy odebrany obrazek SSTV (a jeśli zaznaczone, także każdą mapę pogody) w chwili zapisu, ułożony tak jak robi to QSSTV, więc strony WWW napisane dla QSSTV działają bez zmian.

settings-picup-upload-received-pictures = Wysyłaj odebrane obrazki

settings-picup-server = Serwer

settings-picup-port = Port

settings-picup-security = Zabezpieczenie

settings-picup-user = Użytkownik

settings-picup-password = Hasło

settings-picup-certificate = Certyfikat

settings-picup-trusted-when-computer-s-operating = Zaufany, gdy ufa mu system operacyjny tego komputera, tak jak zrobiłaby to tutaj przeglądarka. Prywatny urząd certyfikacji można dodać poniżej (PEM).

settings-picup-extra-ca = Dodatkowy urząd (CA)

settings-picup-only-certificate-fingerprint-accepted-way = Przyjmowany jest tylko certyfikat z tym odciskiem — sposób na zaufanie serwerowi z certyfikatem z własnym podpisem. TEST pokazuje odcisk serwera.

settings-picup-any-certificate-accepted-link-encrypted = ⚠ Przyjmowany jest każdy certyfikat. Połączenie jest szyfrowane, ale każdy po drodze może podszyć się pod serwer i odczytać hasło.

settings-picup-plain-ftp-sends-password-pictures = ⚠ Zwykłe FTP wysyła hasło i obrazki bez szyfrowania.

settings-picup-sstv = SSTV

settings-picup-sstv-dir = Katalog SSTV

settings-picup-weather-fax = Faks pogodowy

settings-picup-wefax-dir = Katalog WEFAX

settings-picup-empty-login-directory = Puste oznacza katalog logowania.

settings-picup-file-names = Nazwy plików

settings-picup-format = Format

settings-picup-add-extension = dodaj rozszerzenie

settings-picup-image1-png-rather-than-qsstv = image1.png zamiast gołego image1 jak w QSSTV

settings-picup-caption-bar = Pasek z opisem

settings-picup-time-frequency-mode-sender-s = Czas, częstotliwość, tryb i FSK ID nadawcy u góry, tak jak rysuje to QSSTV. Oznaczana jest tylko wysłana kopia.

settings-picup-fit-960-768 = Dopasuj do 960 × 768

settings-picup-qsstv-s-heartbeat-tiny-picture = Sygnał życia QSSTV: maleńki obrazek, którego wysokość to minuta, wysyłany obok każdego, i zmieniany na szeroki na dwa piksele, gdy program się zamyka.

settings-picup-nat-workaround = Obejście NAT

settings-picup-ignore-private-address-server-s = Ignoruj prywatny adres w odpowiedzi serwera w trybie pasywnym i używaj własnego adresu serwera — dla serwera za NAT, który nie zna swojego publicznego adresu.

settings-picup-apply = {" "}ZASTOSUJ{" "}

settings-picup-test = TEST

settings-picup-connect-settings-above-applied-not = Połącz z ustawieniami powyżej — zastosowanymi albo nie — zaloguj się, zapisz i usuń mały plik w każdym katalogu wysyłania.

settings-picup-checking = sprawdzam…

settings-picup-trust-certificate = Zaufaj temu certyfikatowi

settings-picup-pin-switch-pinned-fingerprint-one = Przypnij go: przełącz na „Przypięty odcisk” z tym odciskiem. Najpierw sprawdź go z serwerem — to jest to, co serwer powiedział, a nie dowód, kim jest. Potem ZASTOSUJ.

settings-picup-last-upload = Ostatnie wysłanie

settings-profiles-profiles-station-s-saved-setups = Profile: zapisane ustawienia stacji

settings-profiles-profile-captures-whole-working-setup = Profil zapamiętuje całe ustawienie robocze — częstotliwości i VFO, tryb i filtry, wzmocnienia, wysterowanie i anteny, Twój znak i szablony wiadomości oraz rejestry pasm — i przywraca je jednym kliknięciem. Sprzęt (interfejs, urządzenia audio, konwertery) jest celowo pomijany: profil to sposób, w jaki pracujesz stacją, a nie radio, na którym ona działa.

settings-profiles-save-current-setup = Zapisz bieżące ustawienia

settings-profiles-profile-name = nazwa profilu

settings-profiles-save = Zapisz

settings-profiles-applies-whatever-sdroxide-attached-dials = Stosuje się do tego, do czego sdroxide jest podłączony: częstotliwości i VFO, tryb i filtry, poziomy, wzmocnienia, wysterowanie, anteny, tożsamość cyfrowa i stosy pasm.

settings-profiles-no-profiles-saved-yet-name = Nie ma jeszcze zapisanych profili — nazwij jeden powyżej i naciśnij Zapisz.

settings-profiles-saved-profiles = Zapisane profile

settings-profiles-apply = Zastosuj

settings-relay-transmit-receive-switch = Przełącznik nadawanie/odbiór

settings-relay-waiting-station-s-t-r = Czekam na konfigurację przełącznika T/R stacji…

settings-relay-closes-contact-while-station-transmits = Zwiera styk, gdy ta stacja nadaje — żeby odłączyć i uziemić wejście antenowe SDR oraz kluczować wzmacniacz albo zewnętrzny przekaźnik T/R po kolei z nim. Działa z tanimi płytkami przekaźników USB (LCUS, KMtronic, Numato), z linią RTS/DTR portu szeregowego do każdego interfejsu, który chce zwarcia PTT, i z czymkolwiek innym przez polecenie zewnętrzne.

settings-relay-hardware = Sprzęt

settings-relay-board = Płytka

settings-relay-lcus-four-byte-a0-command = LCUS to płytka z czterobajtowym poleceniem A0 sprzedawana pod kilkunastoma nazwami; KMtronic i Numato można też zapytać, na co są ustawione

settings-relay-port = Port

settings-relay-choose = — wybierz —

settings-relay-device = Urządzenie

settings-relay-gpio-pin = Pin GPIO

settings-relay-pin-3-every-homebrew-plan = Pin 3 w każdym schemacie domowym i każdej płytce fabrycznej — to ten na końcu obudowy, do którego da się przylutować przewód. Jeśli przekaźnik nie klika, karta jest klonem, który w ogóle nie obsługuje tych pinów.

settings-relay-gpio-chip = Układ GPIO

settings-relay-linux-only-gpiodetect-lists-chips = Tylko Linux. `gpiodetect` wypisuje układy w komputerze.

settings-relay-transmit = Przy nadawaniu

settings-relay-receive = Przy odbiorze

settings-relay-nothing-switched = Nic nie jest przełączane.

settings-relay-starting-program-costs-unpredictable-amount = Uruchomienie programu zajmuje nieprzewidywalnie dużo czasu i nic z tego nie jest wliczane do wyprzedzenia — więc zostaw tu większy zapas niż dla płytki przekaźników. Liczby z tabeli styków nic nie znaczą dla tego połączenia: Twoje polecenia są uruchamiane raz przy kluczowaniu i raz przy zwolnieniu.

settings-relay-contacts = Styki

settings-relay-contact-1-rts-contact-2 = Styk 1 to RTS, a styk 2 to DTR.

settings-relay-no = Nr

settings-relay-gpio = GPIO

settings-relay-name = Nazwa

settings-relay-job = Zadanie

settings-relay-tx-closes = TX zwiera

settings-relay-lead = Wyprzedzenie

settings-relay-hold = Podtrzymanie

settings-relay-line-s-offset-chip-bcm = Numer linii w tym układzie — numer BCM na złączu Raspberry Pi, który nie jest fizycznym numerem pinu

settings-relay-sdr-antenna = Antena SDR

settings-relay-decides-default-timings-what-log = Decyduje o domyślnych czasach i o tym, jak nazywa go log — a dla dekodera pasm o tym, że styk podąża za tabelą pasm poniżej

settings-relay-transmitting-energises-coil-off-transmitting =
    Wł.: nadawanie zasila cewkę. Wył.: nadawanie ją zwalnia.

    To decyzja o okablowaniu, zanim stanie się ustawieniem — zobacz uwagę poniżej.

settings-relay-how-long-before-rf-contact = Na ile przed w.cz. ten styk przechodzi ze słowa RX swojego pasma na słowo TX. Przestrojenie przestawia go od razu; to jest dla kluczowania, kiedy filtr tylko do nadawania musi być w obwodzie, zanim pojawi się moc.

settings-relay-closed-long-before-rf-small = Zwarty na tyle przed w.cz. Mały przekaźnik koncentryczny przełącza w 5 do 15 ms. Nadawanie czeka na najdłuższy z tych czasów, więc duża wartość to słyszalna przerwa w dźwięku odbioru; wszystko powyżej 250 ms jest ignorowane.

settings-relay-how-long-after-rf-stops = Na ile po ustaniu w.cz. ten styk wraca ze słowa TX na słowo RX.

settings-relay-opened-long-after-rf-stops = Rozwarty na tyle po ustaniu w.cz. Celowo dłużej niż wyprzedzenie: oddanie anteny chwilę później nic nie kosztuje, a oddanie jej za wcześnie kosztuje odbiornik SDR. Zero to prawdziwa odpowiedź i właściwa dla linii kluczowania wzmacniacza.

settings-relay-test = {" "}TEST{" "}

settings-relay-not-while-station-air = Nie wtedy, gdy stacja nadaje

settings-relay-close-contact-half-second-so = Zewrzyj ten styk na pół sekundy, żeby usłyszeć przekaźnik i sprawdzić okablowanie przy zimnym nadajniku

settings-relay-remove = Usuń

settings-relay-add-contact = + dodaj styk

settings-relay-if-will-not-answer = Gdy nie odpowiada

settings-relay-switch-exists-protect-receiver-not = Przełącznik, który istnieje, żeby chronić odbiornik, nie jest wart posiadania, jeśli po cichu przestaje chronić — więc odmowa jest ustawieniem domyślnym. Wybierz drugą opcję tam, gdzie luźny kabel USB kończący Twoje zawody jest gorszym wynikiem.

settings-relay-order-timings-longest-lead-closes = Kolejność wynika z czasów: najdłuższe wyprzedzenie zwiera pierwsze, a najdłuższe podtrzymanie rozwiera ostatnie. Daj więc przekaźnikowi antenowemu dłuższe wyprzedzenie i dłuższe podtrzymanie, a wzmacniaczowi krótsze z obu — wtedy antena jest zawsze przełączona, zanim wzmacniacz zostanie wykluczowany, a wzmacniacz zawsze zwalnia, zanim antena wróci.

settings-relay-transmit-sense-input = Wejście wykrywania nadawania

settings-relay-when-transceiver-keys-itself-own = Gdy transceiver kluczuje się sam — własnym przyciskiem mikrofonu, przełącznikiem nożnym, VOX albo kluczem — sdroxide dowiaduje się o tym, pytając przez CAT, a odpowiedź przychodzi kilkaset milisekund po rozpoczęciu relacji. Podłącz linię SEND radia przez transoptor do wejścia sterującego na tym samym porcie, a zobaczy to w kilka milisekund. Miernik i blokada nadawania stają się z tym szybsze.

settings-relay-line = Linia

settings-relay-transmitting = Nadawanie to

settings-relay-high-line = stan wysoki

settings-relay-most-opto-isolated-interfaces-pull = Większość interfejsów z transoptorem ściąga linię w dół, gdy radio nadaje, więc zwykle jest to wyłączone

settings-relay-belongs-radio = Należy do radia

settings-relay-which-radio-tab-sensed-transceiver = Którą kartą radia jest wykrywany transceiver. Na stacji z jednym radiem to 1 i nic od tego nie zależy.

settings-relay-needs-serial-port-handshake-lines = Wymaga portu szeregowego — linie sterujące są na nim.

settings-relay-wiring-only-fail-safe-survives = Okablowanie to jedyne zabezpieczenie, które przetrwa ten program.

settings-relay-choose-tx-closes-so-de = Wybierz „TX zwiera” tak, żeby styk *bez zasilania* był w stanie, jakiego chcesz, gdy płytka jest odłączona, komputer wyłączony albo sdroxide nie działa. Przy okablowaniu, w którym brak zasilania oznacza uziemienie, martwy przekaźnik zostawia SDR głuchym — irytujące, ale bezpieczne. Przy okablowaniu odwrotnym martwy przekaźnik plus jedno nadawanie to martwy odbiornik SDR. Z prawdziwym wzmacniaczem za nim wybierz pierwsze.

settings-relay-cannot-protect-first-instant-over = To nie ochroni pierwszej chwili relacji rozpoczętej w radiu. Kluczuj radio z sdroxide, a styki zawsze wyprzedzą w.cz.; podłącz wejście wykrywania powyżej, a nadążą w ciągu milisekund. Dla odbiornika SDR naprawdę wartego ochrony użyj dodatkowo sprzętowego przełącznika T/R sterowanego w.cz. — żaden program na komputerze nie może być całą odpowiedzią.

settings-relay-contacts-transmit = styki w stanie NADAWANIA

settings-relay-not-open = Nie otwarty.

settings-relay-status-unknown-press-apply = Stan nieznany — naciśnij ZASTOSUJ.

settings-relay-station-air-apply-will-take = Stacja nadaje — ZASTOSUJ zadziała po tej relacji.

settings-relay-band-decoder-outputs = Wyjścia dekodera pasm

settings-relay-one-control-word-per-band = Jedno słowo sterujące na pasmo: bit 0 to styk 1, bit 1 styk 2 i tak dalej, zgodnie z numeracją powyżej. RX podąża za pasmem częstotliwości odbioru; TX za pasmem radia, które zostało kluczowane, przełączane z wyprzedzeniem każdego styku przed w.cz. i z powrotem po jego podtrzymaniu — daj im tę samą wartość dla filtra, któremu jest obojętne, w którą stronę idzie w.cz., i różne dla obejścia przedwzmacniacza tylko do odbioru albo zestawu filtrów dolnoprzepustowych tylko do nadawania. Pasma zostawione na 0 niczego nie ustawiają. Działa po Zastosuj / połącz ponownie.

settings-relay-band = Pasmo

settings-relay-rx = RX

settings-relay-tx = TX

settings-relay-outputs-asserted = Ustawione wyjścia

settings-relay-other = Inne

settings-relay-everywhere-outside-amateur-bands-short = Wszędzie poza pasmami amatorskimi — nasłuch krótkofalowy i wszystko, na co trafia częstotliwość transwertera, a czego nie obejmuje żadne pasmo.

settings-relay-apply = {" "}ZASTOSUJ{" "}

settings-relay-persist-re-open-switch = Zapisz i otwórz (ponownie) przełącznik

settings-remote-connect-server = Połącz z serwerem

settings-remote-drive-sdroxide-running-somewhere-else = Steruj sdroxide działającym gdzie indziej — komputerem w shacku, zdalną lokalizacją — przez sieć. Uruchom go tam z --server i wpisz tutaj jego adres. Radio, dekodery i dziennik zostają na tamtym komputerze; ten ekran dostaje wodospad i dźwięk, a używasz jego głośników i mikrofonu.

settings-remote-address = Adres

settings-remote-host-name-ip = nazwa hosta albo IP

settings-remote-machine-running-sdroxide-server-host = Komputer, na którym działa sdroxide --server: nazwa hosta, adres IPv4 albo IPv6 lub pełny adres URL ws:// (albo wss://), jeśli serwer stoi za odwrotnym proxy — URL jest używany dokładnie tak, jak wpisany, i ignoruje port oraz przełącznik poniżej.

settings-remote-port = Port

settings-remote-port-server-listens-server-port = Port, na którym słucha ten serwer — server_port w jego config.toml. 4950, chyba że dostał --port.

settings-remote-secure = Bezpieczne

settings-remote-wss-tls = wss:// (TLS)

settings-remote-tick-where-server-sits-behind = Zaznacz to, gdy serwer stoi za czymś, co obsługuje za niego HTTPS — odwrotnym proxy na porcie 443, czyli zwykłym sposobem dostępu do stacji przez otwarty internet. Własny serwer sdroxide mówi zwykłym ws:// i tego nie chce.

settings-remote-connect = {" "}POŁĄCZ{" "}

settings-remote-open-station-radio-tab-own = Otwórz tę stację jako osobną kartę radia

settings-remote-client-cannot-hold-second-connection = Ten klient nie może utrzymać drugiego połączenia.

    Jeśli serwer prosi o nazwę użytkownika i hasło, jego ekran logowania pojawi się w nowej karcie. Zwykłe połączenie ws:// nie szyfruje niczego z tego, więc przez otwarty internet puść je przez VPN albo tunel SSH, albo postaw HTTPS przed serwerem i zaznacz Bezpieczne powyżej.

settings-servers-wsjt-x-udp-broadcast = Rozgłaszanie UDP WSJT-X

settings-servers-waiting-station-s-wsjt-x = Czekam na konfigurację rozgłaszania WSJT-X stacji…

settings-servers-sends-decodes-station-status-logged = Wysyła dekodowania, stan stacji i zalogowane QSO tak jak WSJT-X, więc GridTracker, JTAlert, N1MM+ i Log4OM działają z sdroxide bez zmian. Tylko wyjście — nic na tym gnieździe nie może dotknąć radia.

settings-servers-enable = Włącz

settings-servers-send = Wysyłaj do

settings-servers-t-127-0-0-1-reaches = 127.0.0.1 dociera do klientów na tym komputerze; adres w sieci lokalnej albo grupa multicast (224.0.0.1) dociera do innych

settings-servers-port = Port

settings-servers-t-2237-port-every-client-defaults = 2237 to domyślny port każdego klienta

settings-servers-identify = Przedstawiaj się jako

settings-servers-name-clients-see-some-loggers = Nazwa, którą widzą klienci. Niektóre logi przyjmują tylko ruch przedstawiający się jako WSJT-X.

settings-servers-n1mm-contactinfo-broadcast = Rozgłaszanie contactinfo N1MM+

settings-servers-same-news-n1mm-s-words = Te same informacje w języku N1MM: jeden datagram XML na zalogowaną łączność, dla logów, które słuchają N1MM, a nie WSJT-X — most World Radio League przyjmuje jedno i drugie. Tylko łączności; w tym protokole nie ma strumienia dekodowań. Własny przełącznik i własny port, bo stacja może chcieć obu.

settings-servers-t-127-0-0-1-reaches-2 = 127.0.0.1 dociera do klientów na tym komputerze. N1MM sam radzi dla sieci zawodów adres rozgłoszeniowy tej podsieci — 192.168.1.255 dla sieci 192.168.1.n — który dociera naraz do każdego stanowiska.

settings-servers-t-12060-port-n1mm-s-documentation = 12060 to port zalecany w dokumentacji N1MM

settings-servers-station-name = Nazwa stanowiska

settings-servers-what-n1mm-calls-stationname-name = To, co N1MM nazywa StationName: nazwa komputera, który wysłał pakiet. Logi pokazują ją, żeby odróżnić jedno stanowisko od drugiego.

settings-servers-cw-panel-s-copy-plain = Odbiór z panelu CW jako zwykły tekst, jeden datagram UDP na kawałek, gdy się ustali — dla sterownika stacji, okna CW logu albo skryptu. Bez protokołu: słuchacz po prostu dopisuje to, co przychodzi (spróbuj nc -ul 9998). Wysyłany jest tylko ustalony tekst, nigdy końcówka, którą dekoder jeszcze poprawia. Każde radio ma własny przełącznik.

settings-servers-apply = {" "}ZASTOSUJ{" "}

settings-servers-persist-re-open-broadcast-sockets = Zapisz i otwórz (ponownie) gniazda rozgłaszania

settings-servers-hamlib-rigctld-server = Serwer Hamlib rigctld

settings-servers-waiting-station-s-rigctld-configuration = Czekam na konfigurację rigctld stacji…

settings-servers-listen = Słuchaj na

settings-servers-t-127-0-0-1-machine = 127.0.0.1 (ten komputer)

settings-servers-t-0-0-0-0-whole = 0.0.0.0 (cała sieć)

settings-servers-t-4532-port-every-rigctld-client = 4532 to port, który zakłada każdy klient rigctld

settings-servers-rig-name = Nazwa radia

settings-servers-reported-clients = podawana klientom

settings-servers-max-clients = Maks. klientów

settings-servers-allow-clients-transmit = Pozwól klientom nadawać

settings-servers-off-refuses-every-key-request = Wył. odrzuca każde żądanie kluczowania i przestaje ogłaszać zakres nadawania, więc sam Hamlib odmawia kluczowania.

settings-servers-rigctld-has-no-authentication-0 = ⚠ rigctld nie ma uwierzytelniania. Na 0.0.0.0 każdy, kto dosięgnie tego portu, może stroić i kluczować Twój nadajnik.

settings-servers-t-1-client = 1 klient

settings-servers-not-running = Nie działa.

settings-servers-status-unknown-press-apply = Stan nieznany — naciśnij ZASTOSUJ.

settings-servers-persist-re-bind-server = Zapisz i uruchom (ponownie) serwer

settings-servers-lets-any-hamlib-capable-program = Pozwala każdemu programowi obsługującemu Hamlib sterować tym radiem: częstotliwość, tryb, PTT, split, RIT i moc. W WSJT-X, fldigi albo CQRLOG wybierz radio „Hamlib NET rigctl” (model 2) i wskaż ten adres; w GPredict i N1MM wpisz bezpośrednio host i port. W przeciwieństwie do serwera TCI przenosi tylko sterowanie — bez dźwięku, bez I/Q.

settings-servers-antenna-rotator = Rotor anteny

settings-servers-waiting-station-s-rotator-configuration = Czekam na konfigurację rotora stacji…

settings-servers-host = Host

settings-servers-min-elevation = Min. elewacja

settings-servers-below-rotator-parks-instead-tracking = Poniżej tego rotor parkuje zamiast śledzić — ustaw na swój lokalny horyzont albo linię dachu

settings-servers-azimuth-offset = Przesunięcie azymutu

settings-servers-added-every-command-rotator-whose = Dodawane do każdego polecenia, dla rotora, którego północ jest przesunięta

settings-servers-min-movement = Min. ruch

settings-servers-steps-smaller-than-are-not = Kroki mniejsze niż to nie są wysyłane — gonienie dziesiątych części stopnia zużywa silniki na nic

settings-servers-park-position = Pozycja parkowania

settings-servers-drive-position-when-idle = jedź do pozycji w spoczynku

settings-servers-off-leaves-antenna-wherever-last = Wył. zostawia antenę tam, gdzie skończył się ostatni przelot

settings-servers-not-connected = Nie połączono.

settings-servers-waiting-station-s-tci-server = Czekam na konfigurację serwera TCI stacji…

settings-servers-built-tci-server = Wbudowany serwer TCI

settings-servers-device-name = Nazwa urządzenia

settings-servers-off-leaves-control-receive-streams = Wył. zostawia działające sterowanie i strumienie odbioru, ale każde żądanie kluczowania jest odrzucane.

settings-servers-tci-has-no-authentication-0 = ⚠ TCI nie ma uwierzytelniania. Na 0.0.0.0 każdy, kto dosięgnie tego portu, może stroić i kluczować Twój nadajnik.

settings-wavelog-address = Adres

settings-wavelog-api-key = Klucz API

settings-wavelog-your-wavelog-s-front-page = Adres strony głównej Twojego Wavelog — https://log.example.org albo http://192.168.1.10/wavelog — i klucz z jego strony API. Wysyłanie wymaga klucza do odczytu i zapisu.

settings-wavelog-plain-http-address-internet-api = Zwykłe http:// do adresu w internecie: klucz API idzie bez szyfrowania. W porządku w Twojej własnej sieci; przez internet używaj https://.

settings-wavelog-trusted-cert = Zaufany certyfikat

settings-wavelog-forget-certificate = Zapomnij ten certyfikat

settings-wavelog-go-back-ordinary-checking-against = Wróć do zwykłego sprawdzania według publicznych urzędów certyfikacji — dla serwera, który ma już prawidłowy certyfikat.

settings-wavelog-connection-check-runs-machine-radio = Sprawdzenie połączenia działa na komputerze, do którego jest podłączone radio — użyj tamtejszych ustawień, żeby je przetestować i wypisać lokalizacje stacji.

settings-wavelog-server-presented-certificate-sha-256 = Serwer przedstawił ten certyfikat (SHA-256):

settings-wavelog-compare-your-server-s-e = Porównaj go z certyfikatem swojego serwera — np. `openssl x509 -noout -fingerprint -sha256 -in cert.pem` — i zaufaj mu tylko wtedy, gdy się zgadzają. Od tej chwili przyjmowany jest dokładnie ten certyfikat, a każdy inny odrzucany.

settings-wavelog-trust-certificate = Zaufaj temu certyfikatowi

settings-wavelog-station-location = Lokalizacja stacji

settings-wavelog-none = — brak —

settings-wavelog-press-test-above-list-station = Naciśnij Test powyżej, żeby wypisać lokalizacje stacji zdefiniowane w Twoim Wavelog.

settings-wavelog-default = Domyślna

settings-wavelog-where-qsos-go-when-operating = Dokąd idą QSO, gdy profil pracy nie podaje lokalizacji.

settings-wavelog-profile = Ten profil

settings-wavelog-use-default = Użyj domyślnej

settings-wavelog-not-set = nie ustawiono

settings-wavelog-no-station-location-chosen-uploads = Nie wybrano lokalizacji stacji — wysyłanie będzie się nie udawać, dopóki jej nie wybierzesz.

settings-wavelog-qsos-not-wavelog = QSO, których nie ma w Wavelog

settings-wavelog-every-qso-logbook-wavelog = Każde QSO z dziennika jest w Wavelog.

settings-wavelog-everything-logbook-wavelog-has-not = Wszystko w dzienniku, czego Wavelog nie potwierdził — łącznie z łącznościami sprzed automatycznego wysyłania. Te, które już ma, wracają jako duplikaty i są po prostu oznaczane jako wysłane.

settings-wavelog-set-address-key-station-location = Najpierw ustaw adres, klucz i lokalizację stacji.

settings-wavelog-yes-send-them = Tak, wyślij je

settings-wavelog-cancel = Anuluj

settings-wavelog-download-into-logbook = Pobieraj do tego dziennika

settings-wavelog-downloading-runs-where-radio-attached = Pobieranie działa tam, gdzie jest podłączone radio, do dziennika tamtego komputera — ustaw je tam.

settings-wavelog-download-qsos-start-every = Pobieraj QSO przy starcie i co

settings-wavelog-downloaded-qsos-join-logbook-so = Pobrane QSO dołączają do dziennika, więc FT8 i listy spotów wiedzą, co zrobiłeś z innych programów i radiów. Każde pobranie ściąga tylko to, co nowe.

settings-wavelog-press-test-above-choose-which = Naciśnij Test powyżej, żeby wybrać, które lokalizacje stacji pobierać.

settings-wavelog-sync-now = Synchronizuj teraz

settings-wavelog-fetch-what-wavelog-has-added = Pobierz to, co Wavelog dodał od ostatniego pobrania. Najpierw stosuje ustawienia powyżej.

settings-wavelog-full-resync = Pełna synchronizacja…

settings-wavelog-download-ticked-locations-whole-compare = Pobierz zaznaczone lokalizacje w całości i porównaj z logiem: QSO edytowane albo usunięte w Wavelog lub z lokalizacji, która nie jest już zaznaczona, są wyrównywane. Zmiany zobaczysz, zanim cokolwiek się stanie.

settings-wavelog-full-resync-changes-make = Pełna synchronizacja — zmiany do wprowadzenia

settings-wavelog-qsos-logged-here-imported-file = QSO zalogowane tutaj albo zaimportowane z pliku nigdy nie są zmieniane ani usuwane — tylko te, które zostały pobrane z Wavelog.

settings-wavelog-apply = Zastosuj

settings-wavelog-discard = Odrzuć

settings-wavelog-live-radio-status = Stan radia na żywo

settings-wavelog-send-frequency-mode-wavelog-they = Wysyłaj częstotliwość i tryb do Wavelog, gdy się zmieniają

settings-wavelog-radio-name = Nazwa radia

settings-wavelog-pick-radio-wavelog-s-live = Wybierz to radio w logowaniu na żywo w Wavelog, a jego formularz będzie podążał za częstotliwością. Wymaga klucza do odczytu i zapisu. Tylko z głównego radia stacji.

settings-picup-server-fingerprint = Certyfikat serwera SHA-256: { $fingerprint }

settings-profiles-apply-hint = Przywróć stację do „{ $name }”: częstotliwości, VFO, tryb, filtry, wzmocnienia, wysterowanie, anteny, tożsamość i stosy pasm.

settings-profiles-delete = Usuń „{ $name }”

settings-relay-not-usable = Jeszcze nie do użycia: { $why }

settings-relay-receiving = odbiór

settings-relay-rx-tx-words = { $rx } / TX { $tx }

settings-servers-n-clients = { $n ->
        [one] { $n } klient
       *[other] { $n } klientów
    }

settings-servers-listening = ● Słucha na { $addr } — { $clients }

settings-servers-failed = Błąd: { $error }

settings-servers-rotator-at = ● Połączono — antena na { $az }° az, { $el }° el

settings-wavelog-call-mismatch = Lokalizacja „{ $location }” to { $station_call }, a logujesz jako { $call } — Wavelog odrzuci te QSO.

settings-wavelog-grid-mismatch = Lokalizacja „{ $location }” jest w { $station_grid }, a Twój lokator to { $grid } — Wavelog odrzuci te QSO.

settings-wavelog-location-n = lokalizacja nr { $id }

settings-wavelog-saved-with-callsign = Zapisane ze znakiem ({ $call }) w Ustawienia → Profile, żeby profil portable mógł logować do lokalizacji portable.

settings-wavelog-owed = { $n } { $n ->
        [one] QSO zalogowane
       *[other] QSO zalogowanych
    } od włączenia automatycznego wysyłania wciąż do wysłania — ponawiane co 5 minut.

settings-wavelog-send-unsent = Wyślij { $n } { $n ->
        [one] QSO, którego
       *[other] QSO, których
    } jeszcze nie ma w Wavelog…

settings-wavelog-send-confirm = Wysłać { $n } QSO do { $location }? Najpierw zostaną zastosowane ustawienia.

settings-wavelog-plan-add = • { $n } QSO z Wavelog do dodania do logu

settings-wavelog-plan-update = • { $n } pobranych QSO zmienionych w Wavelog do zaktualizowania

settings-wavelog-plan-remove = • { $n } pobranych QSO, których nie ma już w Wavelog (albo z niezaznaczonej lokalizacji), do usunięcia

settings-wavelog-plan-mark = • { $n } Twoich własnych QSO do oznaczenia jako będące w Wavelog

txaudio-heard-too-little-speech-talk = Usłyszałem za mało mowy — mów normalnie przez całe odliczanie i spróbuj ponownie.

txaudio-tx-audio = Dźwięk TX

txaudio-mode-not-voice-mode-so = Ten tryb nie jest trybem fonicznym, więc nic, co wysyła, nie przechodzi przez tor. Ustawienia zrobione tutaj działają w SSB, AM i FM.

txaudio-bypass = OBEJŚCIE

txaudio-switch-every-stage-out-once = Wyłącz naraz wszystkie stopnie, łącznie z odszumiaczem, żeby mikrofon szedł bez obróbki. Kliknij ponownie, żeby przywrócić dokładnie te stopnie, które były włączone — najszybsze porównanie A/B tego, co robi tor.

txaudio-denoise = ODSZUMIANIE

txaudio-rnnoise-microphone-ahead-every-other = RNNoise na mikrofonie, przed wszystkimi innymi stopniami, więc szum pomieszczenia jest usuwany, zanim bramka albo kompresor zdążą go podnieść. Dodaje około 10 ms opóźnienia.

txaudio-digital-voice = GŁOS CYFROWY

txaudio-also-run-freedv-rade-digital = Puszczaj przez tor także głos cyfrowy FreeDV / RADE. Domyślnie wyłączone: wokoder jest wytrenowany na naturalnej mowie i może gorzej dekodować mocno obrobiony głos, więc wypróbuj to na antenie, zanim na tym polegasz. Dźwięk TCI i tryby cyfrowe nigdy nie przechodzą przez tor.

txaudio-test = Test

txaudio-rec = {" "}⏺ REC{" "}

txaudio-play = {" "}▶ ODTWÓRZ{" "}

txaudio-play-test-phrase-through-chain = Odtwórz frazę testową przez tor w obecnych ustawieniach, na Twoich głośnikach. Reguluj podczas odtwarzania i słuchaj zmiany. Dźwięk odbioru jest w tym czasie zastąpiony.

txaudio-recording = nagrywam…

txaudio-no-phrase-yet = jeszcze brak frazy

txaudio-live = Na żywo

txaudio-live-2 = {" "}🎧 NA ŻYWO{" "}

txaudio-hear-your-microphone-through-chain = Słuchaj swojego mikrofonu przez tor podczas mówienia, bez kluczowania nadajnika. Używaj słuchawek: przez głośniki będzie sprzężenie. Słyszysz się z opóźnieniem kilkudziesięciu milisekund, co utrudnia mówienie — ustawiaj poziomy na miernikach, a brzmienie oceniaj przez REC / ODTWÓRZ. Dźwięk odbioru jest w tym czasie zastąpiony; naciśnięcie PTT to zatrzymuje.

txaudio-meters = {" "}MIERNIKI{" "}

txaudio-run-your-microphone-through-chain = Puść mikrofon przez tor tylko dla mierników: nic w głośnikach, więc bez opóźnienia, które przeszkadza w mówieniu, i bez sprzężenia. Sposób na ustawienie wzmocnienia mikrofonu i wejścia, progu bramki i tego, jak mocno pracuje kompresor. Dźwięk odbioru gra dalej; naciśnięcie PTT to zatrzymuje.

txaudio-monitoring-live-use-headphones-speakers = Odsłuch na żywo — używaj słuchawek, bo głośniki dadzą sprzężenie z mikrofonem.

txaudio-voice-modes-only-tci-clients = Tylko tryby foniczne. Klienci TCI i tryby cyfrowe omijają tor; gdy jest używany, trzymaj własny korektor TX i procesor radia na płasko.

txaudio-auto-set-stopped-microphone-was = Automatyczne ustawianie zatrzymane: mikrofon został zajęty.

txaudio-microphone-may-clipping-before-gets = {" "}Mikrofon może być przesterowany, zanim sygnał tu dotrze — zmniejsz jego własne wzmocnienie, jeśli brzmi ostro.

txaudio-level = Poziom

txaudio-mic-control-same-one-transmit = Regulacja Mic — ta sama co na pasku nadawania, wspólna dla wszystkich profili. 0 dB w środku, +6 dB na górze.

txaudio-mic = Mic

txaudio-gain-top-mic-microphone-stored = Wzmocnienie dodatkowo do Mic dla tego mikrofonu, zapisywane z profilem. Progi gotowych ustawień zakładają głos ze szczytami około -10 dBFS na mierniku IN; Automatyczne ustawianie ustawia go tam. Zostaje przy OBEJŚCIU i dotyczy też głosu cyfrowego: to poziom, a nie obróbka.

txaudio-input = Wejście

txaudio-auto-set = Ustaw automatycznie

txaudio-auto-set-cancelled = Automatyczne ustawianie anulowane.

txaudio-talk-now-you-would-air = Mów teraz, tak jak na antenie…

txaudio-db = -∞ dB

txaudio-chain = Tor

txaudio-order-audio-meets-them = W kolejności, w jakiej spotyka je dźwięk

txaudio-switch-stage = Włącz ten stopień

txaudio-earlier-chain = Wcześniej w torze

txaudio-later-chain = Później w torze

txaudio-output-limiter = Ogranicznik wyjściowy

txaudio-output = Wyjście

txaudio-trim-limiter-always-last = Korekta i ogranicznik — zawsze na końcu

txaudio-profiles = Profile…

txaudio-gate-expander = Bramka / ekspander

txaudio-pushes-room-noise-fan-rumble = Ścisza w przerwach szum pomieszczenia, buczenie wentylatora i syk. Ustaw próg tuż nad poziomem szumu i poniżej najcichszych sylab.

txaudio-gate = BRAMKA

txaudio-hard-gate-10-1-down = Twarda bramka: 10:1, do -40 dB

txaudio-expander = EKSPANDER

txaudio-gentle-expander-2-1-never = Łagodny ekspander: 2:1, nigdy więcej niż -15 dB — pomieszczenie nigdy nie milknie całkiem

txaudio-reset = RESETUJ

txaudio-back-defaults = Powrót do domyślnych

txaudio-threshold = Próg

txaudio-below-gate-starts-close = Poniżej tego bramka zaczyna się zamykać.

txaudio-return = Powrót

txaudio-hysteresis-once-open-closes-only = Histereza: raz otwarta zamyka się dopiero tyle poniżej progu, więc głos krążący przy progu nie powoduje trzepotania bramki.

txaudio-hold = Podtrzymanie

txaudio-how-long-stays-open-after = Jak długo zostaje otwarta po ucichnięciu głosu, żeby końcówki słów nie były obcinane.

txaudio-release = Zwolnienie

txaudio-how-fast-closes-once-hold = Jak szybko się zamyka po podtrzymaniu. Wydłuż, jeśli bramka pompuje.

txaudio-floor = Dno

txaudio-most-ever-turns-pauses-down = Najwięcej, ile kiedykolwiek ścisza przerwy.

txaudio-ratio = Stosunek

txaudio-how-steeply-closes-below-threshold = Jak stromo zamyka się poniżej progu.

txaudio-look-ahead = Wyprzedzenie

txaudio-opens-much-before-word-starts = Otwiera się tyle przed początkiem słowa, żeby pierwsza spółgłoska nie była ucięta. Dodaje takie samo opóźnienie do wszystkiego, co jest nadawane.

txaudio-high-pass-low-shelf-two = Górnoprzepustowy, półka dolna, dwa szczyty, półka górna i dolnoprzepustowy. Przeciągnij punkt na krzywej albo ustaw go poniżej. Ustaw dolnoprzepustowy na szerokość filtra nadawania.

txaudio-flat = PŁASKO

txaudio-every-band-back-0-db = Wszystkie pasma z powrotem na 0 dB, obie krawędzie wyłączone

txaudio-freq = Częst.

txaudio-gain = Wzmocn.

txaudio-q-slope = Q / Nachylenie

txaudio-high-pass = Górnoprzepustowy

txaudio-removes-handling-noise-breath-pops = Usuwa szumy dotyku, podmuchy oddechu i przydźwięk poniżej częstotliwości granicznej.

txaudio-low-shelf = Półka dolna

txaudio-body-mud-cut-little-here = Pełnia albo buczenie: przytnij tu trochę dla głosu, który brzmi jak z pudełka.

txaudio-peak-1 = Szczyt 1

txaudio-bump-dip-voice-band-often = Podbicie albo dołek w paśmie głosu — często cięcie w okolicy 300–500 Hz.

txaudio-peak-2 = Szczyt 2

txaudio-presence-lift-around-2-3 = Obecność: podbicie około 2–3 kHz to to, co przebija się w SSB.

txaudio-high-shelf = Półka górna

txaudio-brightness = Jasność.

txaudio-low-pass = Dolnoprzepustowy

txaudio-stops-energy-above-transmit-filter = Zapobiega wydawaniu w modulatorze energii powyżej filtra nadawania.

txaudio-t-24-db-oct = 24 dB/okt.

txaudio-t-12-db-oct = 12 dB/okt.

txaudio-click-steeper-gentler-slope = Kliknij, żeby zmienić na bardziej stromy albo łagodniejszy spadek

txaudio-de-esser = De-esser

txaudio-turns-down-only-sibilant-band = Ścisza tylko pasmo sybilantów, gdy „s” i „sz” przekraczają próg, więc reszta głosu zachowuje swój poziom. Znajdź częstotliwość, przestrajając ją podczas mówienia „sześć szyszek susząc szosę” i zostawiając tam, gdzie syczenie jest najgłośniejsze.

txaudio-frequency = Częstotliwość

txaudio-centre-sibilant-band = Środek pasma sybilantów.

txaudio-width-band-higher-narrower = Szerokość pasma — wyżej znaczy węziej.

txaudio-band-level-where-reduction-starts = Poziom pasma, od którego zaczyna się redukcja. Za nisko, a pracuje cały czas i przytłumia głos.

txaudio-amount = Ilość

txaudio-most-band-ever-turned-down = Najwięcej, ile pasmo jest kiedykolwiek ściszane. Zacznij od około -6 dB.

txaudio-attack = Atak

txaudio-how-fast-reacts = Jak szybko reaguje.

txaudio-how-fast-lets-go = Jak szybko puszcza.

txaudio-compressor = Kompresor

txaudio-brings-quiet-syllables-up-holds = Podnosi ciche sylaby i przytrzymuje głośne. Celuj w 3–6 dB redukcji na szczytach; więcej niż 10 dB to wyraźna kompresja, lepsza do zawodów.

txaudio-level-above-which-starts-compress = Poziom, powyżej którego zaczyna kompresować.

txaudio-how-hard-compresses-above-threshold = Jak mocno kompresuje powyżej progu.

txaudio-how-fast-reacts-peak-10 = Jak szybko reaguje na szczyt. 10–25 ms zachowuje wyraźne spółgłoski.

txaudio-how-fast-recovers = Jak szybko wraca.

txaudio-knee = Kolano

txaudio-soft-knee-width-0-hard = Szerokość miękkiego kolana; 0 to twarde kolano.

txaudio-makeup = Wyrównanie

txaudio-gain-after-compression-bring-level = Wzmocnienie po kompresji, żeby przywrócić poziom.

txaudio-drive = Wysterowanie

txaudio-gain-ahead-compressor-so-more = Wzmocnienie przed kompresorem, żeby większa część głosu przekraczała próg — podnosi moc średnią. Używaj razem z ogranicznikiem wyjściowym.

txaudio-phase = Faza

txaudio-all-pass-phase-rotator-ahead = Wszechprzepustowy obracacz fazy przed detektorem. Wyrównuje niesymetryczne szczyty głosu, więc ten sam poziom szczytowy niesie większą moc średnią. 4 to typowe ustawienie radiofoniczne; 0 to wyłączone.

txaudio-last-stage-trim-look-ahead = Ostatni stopień: korekta i ogranicznik z wyprzedzeniem, który trzyma każdy szczyt pod sufitem bez rozprysków, jakie daje twarde obcinanie. Domyślnie wyłączony, żeby włączenie toru nie zmieniało już ustawionego wysterowania.

txaudio-limiter = Ogranicznik

txaudio-on = Wł.

txaudio-ceiling = Sufit

txaudio-no-peak-leaves-chain-above = Żaden szczyt nie wychodzi z toru powyżej tego.

txaudio-trim = Korekta

txaudio-output-gain-ahead-limiter = Wzmocnienie wyjściowe przed ogranicznikiem.

txaudio-off = {"  "}wył.

txaudio-meters-move-while-you-transmit = Mierniki ruszają się, gdy nadajesz relację foniczną, odtwarzasz frazę testową albo uruchomisz NA ŻYWO lub MIERNIKI.

txaudio-profiles-2 = Profile

txaudio-profile-whole-chain-every-stage = Profil to cały tor: ustawienia każdego stopnia, które są włączone, ich kolejność i wzmocnienie wejścia dla Twojego mikrofonu. Wczytanie profilu zastępuje tor; regulacja Mic i wysterowanie zostają, jak są.

txaudio-name = Nazwa

txaudio-save = Zapisz

txaudio-store-chain-now-under-name = Zapisz tor w obecnym stanie pod tą nazwą, zastępując profil o tej samej nazwie

txaudio-import = Importuj…

txaudio-read-profile-json-file = Wczytaj profil z pliku .json

txaudio-tx-audio-profile = Profil dźwięku TX

txaudio-no-profiles-yet-save-stores = Nie ma jeszcze profili. Zapisz zapamiętuje tor, który masz teraz ustawiony.

txaudio-load = Wczytaj

txaudio-export = Eksportuj…

txaudio-delete = Usuń

txaudio-starting-points = Punkty wyjścia

txaudio-set-your-level-auto-set = Najpierw ustaw poziom przez Ustaw automatycznie — progi gotowych ustawień to zakładają — a potem dostrajaj od tego miejsca, zamiast nadawać od razu po wczytaniu: nagraj frazę i posłuchaj po każdej zmianie. Gotowe ustawienie zachowuje Twoje wzmocnienie wejścia.

txaudio-profile-loaded = Profil wczytany.

solar-prop = PROP

solar-where-signals-are-actually-getting =
    Gdzie sygnały naprawdę przechodzą, pasmo po paśmie. Każdy odbiór, w którym ta stacja bierze udział — WSPR, FT8/FT4, JS8 i dziennik — jest umieszczany w środku swojej ścieżki, czyli w miejscu jonosfery, które go odbiło, a nie przy dalekiej stacji. To więc mapa nieba, a nie tego, gdzie mieszkają krótkofalowcy.

    Pokazuje tylko ścieżki, na których końcu była ta stacja. Oceany się świecą, bo tam wypadają środki długich ścieżek; Antarktyda zostaje ciemna, bo nikt z niej nie nadaje. Domyślnie wyłączone — maluje całą planetę.

solar-orbits = ORBITY

solar-orbital-paths = Tory orbit

solar-clouds = CHMURY

solar-cloud-cover-noaa-s-global = Zachmurzenie z globalnej mozaiki satelitów geostacjonarnych NOAA, rysowane jako grubość powietrza, a nie obrazek przyklejony do powierzchni: podczerwień mówi, jak zimny jest wierzchołek każdej chmury, a to mówi, jak wysoko sięga. Burze błyskają wewnątrz wież, które budują.

solar-planets = PLANETY

solar-other-seven-planets-eighteen-their = Pozostałe siedem planet, osiemnaście ich księżyców oraz pierścienie Saturna i Urana. Położenia planet pochodzą z zestawu elementów keplerowskich JPL; księżyce to orbity kołowe dopasowane do JPL Horizons.

solar-coronal-mass-ejection-trajectory-cones = Stożki trajektorii koronalnych wyrzutów masy

solar-sun-obs = OBS. SŁOŃCA

solar-solar-observations-sun-s-disk = Obserwacje Słońca na jego tarczy: obszary aktywne plam i miejsca, z których wyszły rozbłyski

solar-labels = OPISY

solar-body-region-labels = Opisy ciał i obszarów

solar-small-bodies = MAŁE CIAŁA

solar-names-asteroids-comets-they-are = Nazwy planetoid i komet. Same ciała są rysowane i tak — to tylko decyduje, czy rysować z nimi trzydzieści pięć oznaczeń. Niezależnie od ustawienia ciało, na którym jest kamera, i wszystko, co znalazło pole wyszukiwania, zostają podpisane.

solar-decoded-ft8-ft4-stations-path = Zdekodowane stacje FT8/FT4 i ścieżka do stacji, z którą jest łączność

solar-sats = SATELITY

solar-amateur-radio-satellites-their-orbits = Satelity amatorskie, ich orbity i elewacja z Twojego QTH

solar-aurora = ZORZA

solar-auroral-oval-noaa-s-ovation = Owal zorzy z modelu OVATION NOAA, rysowany jako powłoki emisji na ich prawdziwych wysokościach, z równikową krawędzią konturu 10 % zaznaczoną na powierzchni

solar-awards = DYPLOMY

solar-award-coverage-every-dxcc-entity = Pokrycie dyplomów: każdy kraj DXCC pomalowany według tego, czego jeszcze brakuje w Twoim dzienniku. Pomarańczowy płonie tam, gdzie nigdy nie zrobiłeś kraju, bursztynowy tam, gdzie zrobiłeś, ale bez potwierdzenia, przygaszony zielony tam, gdzie wróciło QSL. Podąża za filtrem pasma w oknie DYPLOMY.

solar-view = WIDOK

solar-which-body-camera-orbits-animated = Wokół którego ciała krąży kamera i animowana wycieczka

solar-layers = WARSTWY

solar-what-drawn-orbits-clouds-cmes = Co jest rysowane: orbity, chmury, CME, opisy, QSO, zorza

solar-which-sdo-channel-wraps-sun = Który kanał SDO owija Słońce i jak jest stary

solar-weather = POGODA

solar-aurora-propagation-numbers-which-bands = Zorza, wskaźniki propagacji i które pasma są otwarte

solar-space-weather = POGODA KOSMICZNA

solar-nothing-measured-yet = jeszcze nic nie zmierzono

solar-scale = SKALA

solar-body-moon-orbit-exaggeration = Powiększenie ciał i orbity Księżyca

solar-time = CZAS

solar-scrub-whole-scene-forward-back = Przewijaj całą scenę do przodu i do tyłu

solar-activity = AKTYWNOŚĆ

solar-replay-last-hour-decodes-globe = Odtwórz ostatnią godzinę dekodowań na globusie

solar-what-propagation-heat-map-showing = Co pokazuje mapa cieplna propagacji

solar-propagation = PROPAGACJA

solar-auto = ▶ AUTO

solar-fly-spline-through-set-framed = Przeleć płynną trasą przez zestaw wykadrowanych punktów widzenia. Każdy ruch myszy to przerywa.

solar-moons-ride-circular-orbits-fitted = Księżyce krążą po orbitach kołowych dopasowanych do JPL Horizons: w granicach stopnia czy dwóch od tego, gdzie naprawdę są, i do sześciu dla Mirandy, której płaszczyzna orbity obraca się za szybko, żeby okrąg nadążał.

solar-fetch-everything-again-now = Pobierz teraz wszystko ponownie

solar-all-sats = WSZYSTKIE SAT.

solar-show-every-satellite-element-set = Pokaż każdego satelitę z zestawu elementów, a nie tylko popularne. Pierścienie orbit zostają tylko na wybranych kilku — dziewięćdziesiąt naraz jest nieczytelne.

solar-starting = uruchamiam…

solar-body = ciała{" "}

solar-moon-orbit = orbita Księżyca{" "}

solar-stretch-earth-moon-distance-so = Rozciągnij odległość Ziemia→Księżyc, żeby parę było widać osobno

solar-sun = Słońce{" "}

solar-sun-radius-exaggeration-leave-1 = Powiększenie promienia Słońca. Zostaw 1×, żeby geometria CME była czytelna — spuchnięte Słońce połyka podstawę każdego stożka.

solar-show = POKAŻ

solar-paint-globe-what-getting-through = Maluj globus według tego, co przechodzi

solar-paints-globe-what-getting-through = Maluje globus według tego, co przechodzi, na każdym paśmie. Każdy odbiór jest umieszczany w środku swojej ścieżki — tam, gdzie zadziałała jonosfera — a nie przy dalekiej stacji. Zbudowane z tego, co słyszy ta stacja, plus światowe skimmery, gdy włączona jest sieć Reverse Beacon Network.

solar-display = WYŚWIETLANIE

solar-all-bands = WSZYSTKIE PASMA

solar-every-band-once-one-hue = Wszystkie pasma naraz, każde w jednym odcieniu, mieszające się tam, gdzie dwa się nakładają. Widok na pytanie „jakie są warunki”, a nie „czy dwudziestka jest otwarta”.

solar-one-band = JEDNO PASMO

solar-one-band-cold-hot-blue = Jedno pasmo, od zimnego do gorącego: niebieski, zielony, żółty, czerwony.

solar-band = PASMO

solar-nothing-heard-yet = jeszcze nic nie słychać

solar-bands = PASMA

solar-sources = ŹRÓDŁA

solar-contacts-logbook-path-was-open = Łączności z dziennika. Ścieżka, która była otwarta, bez raportu sygnału wartego tej nazwy — RST to nie SNR, więc liczą się do tego, jak ruchliwa jest komórka, a nigdy do jej zapasu.

solar-stations-reported-hearing-one-downloaded = Stacje, które zgłosiły odbiór tej, pobrane z WSPRnet. Jedyna informacja zwrotna, jaką kiedykolwiek dostaje nadająca radiolatarnia.

solar-reverse-beacon-network-skimmers-what = Skimmery Reverse Beacon Network: co słyszą wszyscy inni, na każdym paśmie, także tych, na których nie ma tego radia. Mniej dokładne od reszty — linia RBN nie ma lokatorów, więc oba końce są umieszczane w środku kraju, co dla małego kraju jest blisko, a dla dużego mocno obok. Włącz w Ustawienia → Spoty.

solar-decodes-station-made-each-measured = Dekodowania zrobione przez tę stację. Każde jest mierzone względem progu własnego trybu, więc raport WSPR i raport FT4 są porównywalne.

solar-memory = PAMIĘĆ

solar-half-life = półokres{" "}

solar-how-long-reception-takes-count = Po jakim czasie odbiór liczy się już tylko w połowie. Pamięć samej jonosfery jest krótka — otwarcie sprzed dwóch godzin nie powinno się kłócić z tym sprzed dwóch minut.

solar-live = NA ŻYWO

solar-follow-band-happens = Śledź pasmo na bieżąco

solar-replay = ⏸ POWTÓRKA

solar-replay-2 = ▶ POWTÓRKA

solar-replay-last-hour-decodes-over = Odtwarzaj ostatnią godzinę dekodowań w kółko

solar-min-ago = {" "}min temu

solar-where-last-hour-globe-showing = Który moment ostatniej godziny pokazuje globus

solar-trail = ślad{" "}

solar-how-long-decode-s-arc = Jak długo łuk dekodowania zostaje na globusie za czołem

solar-speed = szybkość{" "}

solar-how-much-faster-than-real = Ile razy szybciej niż w czasie rzeczywistym biegnie odtwarzanie

solar-qso-layer-off = Warstwa QSO wyłączona

solar-no-decodes-yet = jeszcze brak dekodowań

solar-qth-not-set-enter-your = QTH nie ustawione — wpisz swój lokator w Ustawieniach

solar-mode = TRYB

solar-path = ŚCIEŻKA

solar-sent = WYSŁ.

solar-rcvd = ODEBR.

solar-grid = LOKATOR

solar-dxcc = DXCC

solar-geostationary-always-above-your-horizon = Geostacjonarny — zawsze nad Twoim horyzontem.

solar-no-passes-next-48-hours = Brak przelotów w najbliższych 48 godzinach z Twojego QTH.

solar-start = START

solar-max-el = MAX EL

solar-aos-los-are-azimuths-horizon = AOS/LOS to azymuty na horyzoncie. Czasy w UTC.

solar-locked-unlock = {" "}● ZABLOKOWANY — UNLOCK{" "}

solar-release-satellite-lock = Zwolnij blokadę satelity

solar-lock = {" "}LOCK ON{" "}

solar-track-satellite-main-window-doppler = Śledź tego satelitę w oknie głównym: RX i TX z korekcją Dopplera, uplink przeliczany przez transponder, sterowanie rotorem

solar-no-frequencies-file-one-add = Brak zapisanych częstotliwości dla tego satelity — dodaj je w Ustawienia ▸ TLE.

solar-frequencies-yours = CZĘSTOTLIWOŚCI · TWOJE

solar-frequencies = CZĘSTOTLIWOŚCI

solar-link = ŁĄCZE

solar-downlink-mhz = DOWNLINK (MHz)

solar-uplink-mhz = UPLINK (MHz)

solar-doppler-shifts-these-few-khz = Doppler przesuwa je o kilka kHz w czasie przelotu LEO.

solar-satellite-planet-comet = satelita, planeta albo kometa

solar-planet-asteroid-comet = planeta, planetoida albo kometa

solar-clear-search = Wyczyść wyszukiwanie

solar-no-match = brak wyników

solar-no-sounder = brak sondy

solar-heard = SŁYSZANE ≥

solar-kp = Kp / A

solar-x-ray = Promieniowanie X

solar-observed-above-sounder-better-than = zaobserwowane nad sondą — lepiej niż w modelu

solar-power-n-s = moc N/S

solar-edge-n-s = krawędź N/S

solar-kp-peak-24-h = Szczyt Kp 24 h

solar-observed-forecast = obserwacja | prognoza

solar-bands-open = OTWARTE PASMA

solar-dxcc-coverage = POKRYCIE DXCC

solar-ir-vis = IR+VIS

solar-ir-only = tylko IR

solar-no-deep-convection = brak głębokiej konwekcji

solar-t-1-storm = 1 burza

solar-glancing = {" "}· po stycznej

solar-direction-estimated = {" "}· kierunek szacowany

setup-aprs-setup = Ustawienia APRS

setup-packet-setup = Ustawienia Packet

setup-ft8-ft4-ft2-setup = Ustawienia FT8 / FT4 / FT2

setup-my-callsign = Mój znak

setup-my-grid = Mój lokator

setup-station-call = Znak stacji

setup-ssid-oe3jjs-10-packet-station = Z SSID — OE3JJS-10. Stacja packet zwyczajowo ma inny SSID niż operator, a nic nie jest nadawane, dopóki to nie jest ustawione.

setup-speed = Szybkość

setup-t-9600-needs-radio-s-data = 9600 wymaga portu danych radia. Tor mikrofonowo-głośnikowy niszczy go po obu stronach — to wina radia, nie sdroxide.

setup-tx-delay = Opóźnienie TX

setup-flags-sent-before-frame-so = Flagi wysyłane przed ramką, żeby druga strona nas usłyszała i zsynchronizowała zegar. Przy radiu CAT sam sdroxide potrzebuje 165–240 ms na wejście na nadawanie, a czas gotowości nadawania radia dochodzi do tego.

setup-packet-length = Długość pakietu

setup-bytes = {" "}bajtów

setup-most-single-frame-carries-shorter = Najwięcej, ile niesie jedna ramka. Krótsze ramki przetrwają słabą ścieżkę — powtarzana jest tylko trafiona ramka — i kosztują więcej narzutu. 128 na KF, 256 tam, gdzie ścieżka jest pewna.

setup-frames-sent-before-waiting-acknowledgement = Ramki wysyłane przed czekaniem na potwierdzenie. Więcej lepiej wypełnia dobrą ścieżkę; na złej to więcej do powtarzania.

setup-extended = Rozszerzone

setup-ask-mod-128 = Proś o mod-128

setup-extended-sequence-numbers-window-bigger = Rozszerzone numery sekwencyjne, dla okna większego niż siedem. Wiele węzłów odrzuca tę prośbę ramką DM, co wygląda dokładnie jak stacja, która nie chce z Tobą rozmawiać — więc zostaw wyłączone, chyba że wiesz, że druga strona tego chce.

setup-answer-calls = Odpowiadaj na wywołania

setup-accept-connections = Przyjmuj połączenia

setup-off-winlink-client-which-dials = Wyłącz dla klienta Winlink, który sam się łączy i nie ma powodu odpowiadać. Włącz, żeby być osiągalnym jako stacja równorzędna: wywołanie trafia do panelu terminala i rozmawiasz z tym, kto wołał. Stacja, której łącze jest już zajęte sesją Winlink, odrzuca wywołania do jej zakończenia.

setup-connect-text = Tekst powitalny

setup-what-caller-greeted = czym jest witany wołający

setup-sent-station-connects-us-once = Wysyłany do stacji, która się z nami łączy, gdy łącze zostanie zestawione. Puste nic nie wysyła — co dla wołającego wygląda na awarię.

setup-default-via = Domyślnie przez

setup-oe3xlr-1-oe3xms-1 = OE3XLR-1,OE3XMS-1

setup-digipeater-path-terminal-starts-path = Ścieżka digipeaterów, od której zaczyna terminal. Ścieżka do lokalnego węzła jest za każdym razem ta sama, a przepisywanie jej to sposób na pominięcie skoku.

setup-beacon = Beacon

setup-t-0-disables-timer = 0 wyłącza zegar

setup-beacon-text = tekst beacona

setup-kiss-server = Serwer KISS

setup-serve = Udostępniaj

setup-offer-modem-kiss-tnc-socket = Udostępniaj ten modem jako TNC KISS na gnieździe, żeby Pat, klient APRS albo linuksowy stos AX.25 mogły używać radia.

setup-aprs-call = Znak APRS

setup-callsign-station-beacons-under-ssid = Znak, pod którym ta stacja nadaje beacon, z SSID — OE3JJS-9 dla samochodu, -10 dla I-gate, -5 dla telefonu. Zostaw puste, żeby użyć znaku powyżej.

setup-no-callsign-station-will-not = Brak znaku: ta stacja w ogóle nie będzie nadawać — ani beacona, ani wiadomości, ani potwierdzenia.

setup-symbol = Symbol

setup-two-characters-protocol-carries-them = Dwa znaki tak, jak niesie je protokół: tablica (`/` albo `\`) i kod symbolu. Cyfra albo litera na pierwszym miejscu to nakładka, rysowana na ikonie z tablicy alternatywnej.

setup-path = Ścieżka

setup-wide1-1-wide2-1 = WIDE1-1,WIDE2-1

setup-how-far-you-ask-repeated = Jak daleko prosisz o powtarzanie. To najbardziej brzemienne w skutki ustawienie na kanale: każdy skok mnoży transmisje, które cała sieć robi na jednej wspólnej częstotliwości.

setup-position = Pozycja

setup-my-grid-2 = Z mojego lokatora

setup-beacon-centre-locator-above-reported = Nadawaj w beaconie środek lokatora powyżej, z niedokładnością, jaką lokator naprawdę ma — sześcioznakowy ma kilka kilometrów szerokości i uczciwie jest to powiedzieć. Odznacz, żeby podać dokładne współrzędne.

setup-latitude = Szerokość geogr.

setup-longitude = Długość geogr.

setup-locator = z lokatora

setup-not-coordinate = to nie są współrzędne

setup-comment = Komentarz

setup-sent-every-beacon = wysyłany z każdym beaconem

setup-t-0-default-never-beacons-timer = 0 — domyślnie — nigdy nie nadaje beacona według zegara. Trzydzieści minut to zwyczaj dla stacji stałej; ruchoma nadaje częściej, ale każdy beacon to czyjś czas na kanale.

setup-compressed = Skompresowana

setup-compressed-position-format-third-air = Skompresowany format pozycji: jedna trzecia czasu na antenie i większa dokładność. Czyta go każdy odbiornik od lat 90.

setup-first-goes-out-one-interval = Pierwszy idzie po jednym odstępie od teraz, a nie od razu.

setup-messages = Wiadomości

setup-acknowledge = Potwierdzaj

setup-answer-messages-addressed-you-acknowledgement = Odpowiadaj na wiadomości zaadresowane do Ciebie. Potwierdzenie to transmisja, którą ta stacja robi nieproszona, więc ustawienie tylko do odbioru powinno to wyłączyć — a beacon przestaje wtedy też twierdzić, że jesteś osiągalny.

setup-flags-sent-ahead-every-frame = Flagi wysyłane przed każdą ramką, żeby modem drugiej strony usłyszał nośną i zsynchronizował zegar, zanim zaczną się dane. Musi to trwać dłużej niż wszystko między naciśnięciem nadawania a wypromieniowaniem: sam sdroxide zużywa z tego 165–240 ms przy radiu CAT, a radio biorące dźwięk przez sieć buforuje jeszcze więcej. Za mało, a druga strona nigdy się nie zsynchronizuje — transmisja jest, a nic jej nie dekoduje.

setup-shared-packet-mode = wspólne z trybem packet

setup-keep-stations = Trzymaj stacje

setup-how-long-station-stays-map = Jak długo stacja zostaje na mapie od ostatniego usłyszenia. Względem tego mierzone jest też blaknięcie na mapie, więc krótkie okno pokazuje tylko to, co aktywne.

setup-auto-reply = Automatyczna odpowiedź

setup-answer-snr-grid-status = Odpowiadaj na SNR? / GRID? / STATUS?

setup-answer-direct-question-addressed-you = Odpowiadaj na bezpośrednie pytanie zaadresowane do Ciebie albo do @ALLCALL odpowiedzią, a nie potwierdzeniem. Nigdy nie odpowiada na ruch innej stacji ani samej sobie.

setup-heartbeat = Heartbeat

setup-off = Wył.

setup-turbo-does-not-beacon-local = Turbo nie nadaje beacona — to szybkość lokalna i na UKF.

setup-sends-your-callsign-grid-so = Wysyła Twój znak i lokator, żeby inni wiedzieli, że można Cię odebrać. Pierwszy idzie po jednym odstępie od teraz, a nie od razu.

setup-beacon-frequency = Częstotliwość beacona

setup-t-500-1000-hz = 500–1000 Hz

setup-move-each-beacon-free-slot = Przenoś każdy beacon na wolne miejsce w podpaśmie heartbeat, tak jak robi to JS8Call: tam patrzą stacje wypatrujące beaconów, a to trzyma nadajnik bez obsługi z dala od cudzego QSO. Miejsce jest wybierane w chwili faktycznego nadania beacona, z dala od wszystkiego, co jest dekodowane.

setup-working-freq = Częst. robocza

setup-beacon-where-you-are-working = Nadawaj beacon tam, gdzie pracujesz. Wbrew zwyczajowi pasma, ale trzyma wszystko, co nadajesz, w jednym miejscu.

setup-heartbeat-reply = Odpowiedź na heartbeat

setup-answer-heartbeats-signal-report = Odpowiadaj na heartbeaty raportem sygnału

setup-tell-station-beaconed-how-well = Mów stacji, która nadała beacon, jak dobrze ją odebrałeś. Domyślnie wyłączone: ruchliwe pasmo ma heartbeat w każdej szczelinie, a odpowiadanie na wszystkie zalałoby dokładnie to pasmo, które heartbeaty mają utrzymywać w ciszy. Ograniczone do jednej odpowiedzi na stację co 15 minut i nigdy wtedy, gdy wiadomość jeszcze przychodzi albo masz coś w kolejce do wysłania.

setup-status-message = Wiadomość statusu

setup-tx-period = Okres TX

setup-even = Parzysty

setup-odd = Nieparzysty

setup-auto-sequence = Automatyczna sekwencja

setup-decode-depth = Głębokość dekodowania

setup-fast = Szybkie

setup-normal = Normalne

setup-deep = Głębokie

    Szybkie — jedno przejście, bez odejmowania sygnałów: najszybciej, najmniej dekodowań.
    Normalne — płaskie wieloprzebiegowe odejmowanie: trochę szybciej niż Głębokie, trochę mniej dokładnie.
    Głębokie — wieloprzebiegowe z punktami kontrolnymi: najwięcej dekodowań i ~1,2 s w ruchliwej szczelinie.

setup-auto-tx-frequency = Automatyczna częstotliwość TX

setup-choose-transmit-frequency-automatically-quietest = Wybieraj częstotliwość nadawania automatycznie: najcichsze miejsce w okresie, w którym nadajesz, a nie częstotliwość stacji, której odpowiadasz. Wył. NIE trzyma jej — odpowiada na częstotliwości wołanej stacji. Żeby trzymać, użyj Trzymaj częstotliwość TX.

setup-hold-tx-frequency = Trzymaj częstotliwość TX

setup-pin-transmit-tone-where-nothing = Przypnij ton nadawania tam, gdzie jest. Nic go nie przesuwa: ani odpowiadanie stacji, ani kolejka wywołań, ani wołanie CQ, ani kliknięcie dekodowania czy wodospadu. Ma pierwszeństwo przed Automatyczną częstotliwością TX. Jedynym wyjątkiem jest zmiana pasma: wraca z nią przesunięcie ostatnio ustawione na nowym paśmie. Dla sytuacji, gdy Twoje pozwolenie jest węższe niż plan pasma — przy brytyjskiej częstotliwości 60 m 5357 kHz przydział kończy się na 5358,0, więc ton musi zostać poniżej 1000 Hz.

setup-tx-watchdog = Watchdog TX

setup-stop-transmitting-after-long-no = Przestań nadawać po takim czasie bez odpowiedzi i bez Twojego działania. 0 wyłącza.

setup-give-up-after = Zrezygnuj po

setup-calls = {" "}wywołaniach

setup-contest = Zawody

setup-everyday-exchange-grid-report-rr73 = Codzienna wymiana: lokator, raport, RR73.

setup-european-vhf-contests-send-signal = Europejskie zawody UKF: wysyłaj raport sygnału, numer kolejny i SZEŚCIOznakowy lokator, w układzie wiadomości, który WSJT-X nazywa EU VHF Contest. CQ idzie jako CQ TEST.

setup-serial = Numer

setup-serial-number-next-exchange-will = Numer kolejny, który poniesie następna wymiana. Zwiększa się sam przy logowaniu każdej łączności i jest pamiętany między sesjami — ustawiaj go ręcznie tylko na początku zawodów albo żeby kontynuować tam, gdzie doszedł papierowy log.

setup-needs-6-character-grid = ⚠ wymaga 6-znakowego lokatora

setup-eu-vhf-contest-messages-carry = Wiadomości EU VHF Contest niosą sześcioznakowy lokator (JN88DD, nie JN88). Dopóki Mój lokator go nie ma, wysyłana jest zwykła wymiana.

setup-dxpedition = DXpedycja

setup-ordinary-ft8-operation = Zwykła praca FT8.

setup-calling-dxpedition-running-fox-mode = Wołanie DXpedycji pracującej w trybie Fox: wołaj powyżej 1000 Hz, zejdź na Foxa, gdy odpowie, i loguj na jego RR73 bez wysyłania 73.

setup-run-pile-up-several-signals = Prowadź pile-up: kilka sygnałów naraz, kolejka wołających, obsługiwanych od najsilniejszych i najrzadszych. WOŁAJ CQ go zaczyna, STOP QSO go kończy.

setup-fox-signals = Sygnały Foxa

setup-once = {" "}naraz

setup-simultaneous-transmissions-spaced-60-hz = Jednoczesne transmisje co 60 Hz. Dzielą moc nadajnika, więc więcej sygnałów oznacza, że każdy jest słabszy.

setup-tx-audio = Dźwięk TX

setup-deviation-fm = dewiacja w FM

setup-drive-ssb = wysterowanie w SSB

setup-grid = Lokator

setup-report = Raport

setup-r-report = R+Raport

amp-t-10-w-scale-rescaled = , skala 10 W, przeskalowana

amp-t-10-w-scale = , skala 10 W

amp-t-2-w-scale-rescaled = , skala 2 W, przeskalowana

amp-t-2-w-scale = , skala 2 W

amp-t-100-w-scale-rescaled = , skala 100 W, przeskalowana

amp-t-100-w-scale = , skala 100 W

amp-t-20-w-scale-rescaled = , skala 20 W, przeskalowana

amp-t-20-w-scale = , skala 20 W

amp-rescaled = , przeskalowana

amp-and = {" "}I{" "}

amp-not-while-transmitting-switching-relay = Nie podczas nadawania: przełączanie przekaźnika z w.cz. na nim może go uszkodzić. Najpierw zwolnij nadawanie.

amp-no-amplifier-set-up-choose = Nie skonfigurowano wzmacniacza. Wybierz jego port w Ustawienia → Wzmacniacz.

amp-settings = USTAWIENIA

amp-dock = ZADOKUJ

amp-put-amp-window-back-inside = Włóż okno AMP z powrotem do okna głównego

amp-pop-out = W OKNIE

amp-give-amp-window-window-own = Daj oknu AMP osobne okno, żeby przenieść je na inny ekran

amp-rig = , z radia

amp-rig-flagged-reading = , radio oznaczyło odczyt

amp-drv = , z DRV

amp-rig-s-swr = , z SWR radia

amp-ptt-keys-amplifier-radio-off = PTT kluczuje wzmacniacz razem z radiem; OFF zostawia go na obejściu. Kliknij, żeby przełączyć.

amp-switch-antenna-jack = Przełącz gniazdo antenowe

amp-band-down = Pasmo w dół

amp-band-up = Pasmo w górę

amp-tuner = TUNER

amp-tuned = Dostrojony

amp-tune = TUNE

amp-start-tune-then-key-steady = Rozpocznij strojenie — potem nadaj stałą nośną (CW, FM albo RTTY). Naciśnij ponownie, żeby zatrzymać.

amp-put-tuner-line-bypass = Włącz tuner w tor albo go omiń

amp-tuning = Strojenie…

amp-bottom = DÓŁ

amp-pick-any-reading-either-needle = Wybierz dowolny odczyt dla każdej ze wskazówek. Górna wskazówka jest biała, dolna niebieska.

amp-forward-power-measured-radio-amplifier = Moc padająca, mierzona przez radio: wzmacniacz w OFF jej nie podaje

amp-forward-power-taken-drv-amplifier = Moc padająca, wzięta z DRV: wzmacniacz w OFF jej nie podaje, a na obejściu moc radia przechodzi wprost

amp-forward-power = Moc padająca

amp-reflected-power-measured-radio-amplifier = Moc odbita, mierzona przez radio: wzmacniacz w OFF jej nie podaje

amp-reflected-power-worked-out-fwd = Moc odbita, wyliczona z FWD i SWR: wzmacniacz w OFF jej nie podaje

amp-reflected-power = Moc odbita

amp-standing-wave-ratio-red-past = Współczynnik fali stojącej: czerwony na granicy strojenia lub powyżej (Ustawienia → Ogólne). Sprawdź antenę

amp-standing-wave-ratio-measured-radio = Współczynnik fali stojącej, mierzony przez radio: wzmacniacz w OFF go nie podaje

amp-standing-wave-ratio = Współczynnik fali stojącej

amp-drive-radio = Wysterowanie z radia

amp-drain-supply = Zasilanie drenu

amp-drain-current = Prąd drenu

amp-temp = TEMP

amp-heat-spreader-temperature-yellow-49 = Temperatura radiatora: żółty od 49 °C (120 °F), czerwony powyżej 65 °C (149 °F), wyłączenie powyżej 70 °C (158 °F). Kliknij, żeby przełączyć °C/°F.

amp-c = °C

amp-f = °F

amp-performance = WYDAJNOŚĆ

amp-numbers-hold-peaks-bars-are = liczby trzymają szczyty · paski na żywo

amp-input-power = MOC WEJŚCIOWA

amp-supply-volts-drain-amps = Napięcie zasilania × prąd drenu

amp-efficiency = SPRAWNOŚĆ

amp-output-power-input-power = Moc wyjściowa ÷ moc wejściowa

amp-gain = WZMOCNIENIE

amp-output-power-over-drive-decibels = Moc wyjściowa względem wysterowania, w decybelach

amp-off-line-over-temperature = WYŁĄCZONY · przegrzanie

amp-connected-transmitting = POŁĄCZONO · NADAWANIE

amp-connected = POŁĄCZONO

amp-connecting = Łączę…

amp-atu-bypassed = ATU OMINIĘTY

amp-no-inductance-needed = indukcyjność niepotrzebna

amp-no-capacitance-needed = pojemność niepotrzebna

amp-c-out-antenna-side = C OUT · strona anteny

amp-c-transmitter-side = C IN · strona nadajnika

txaudio-rec-hint = Nagraj frazę testową z mikrofonu — do { $max } s, bez kluczowania nadajnika. Kliknij ponownie, żeby zatrzymać. Jest przechowywana bez obróbki, więc ODTWÓRZ może puścić tę samą frazę przez każdą Twoją zmianę.

txaudio-phrase-length = fraza { $secs } s

txaudio-auto-set-done = Wzmocnienie wejścia ustawione na { $gain } dB (szczyty głosu były { $loud } dBFS).{ $clip }

txaudio-listening = Słucham… { $secs } s

txaudio-auto-set-hint = Mów normalnie przez { $secs } s — tak jak na antenie — a wzmocnienie wejścia zostanie ustawione tak, żeby szczyty Twojego głosu były około { $target } dBFS. Kliknij ponownie, żeby anulować.

txaudio-eq-point = { $hz } Hz, { $db } dB — przeciągnij, żeby przesunąć

txaudio-not-a-profile = To nie jest profil dźwięku TX: { $error }

txaudio-imported = Zaimportowano „{ $name }”.

txaudio-saved = Zapisano „{ $name }”.

txaudio-deleted = Usunięto „{ $name }”.

txaudio-loaded-preset = Wczytano punkt wyjścia „{ $name }”.

solar-age-offline = { $age } · offline

solar-radius-exaggeration = Powiększenie promienia Ziemi/Księżyca (maks. { $max }× przy tej skali orbity Księżyca)

solar-brightest-cell = najjaśniejsza komórka ≈ { $peak } ścieżek · { $bands } { $bands ->
        [one] pasmo
        [few] pasma
       *[other] pasm
    }

solar-hits-in-hour = { $hits } w ciągu godziny

solar-passes-from = { $name } · PRZELOTY Z { $grid }

solar-elements-age = elementy sprzed { $age } · SGP4

solar-point-at = Skieruj na { $az }° ({ $compass }), elewacja { $el }°.

solar-published-as = publikowany jako { $name }

solar-fly-there = { $name } — ↵, żeby tam polecieć

solar-sats-tracked = { $n } z { $total } śledzonych

solar-bodies-found = { $n } z { $total } ciał

solar-sats-and-bodies = { $n } z { $total } śledzonych · { $bodies } z { $bodies_total } ciał

solar-confidence-on-band = { $confidence } na { $band }

solar-kp-now = { $kp } teraz

solar-kp-in = { $kp } za { $hours } h

solar-valid-age = ważne { $valid } · sprzed { $age }

solar-full-bar = pełny pasek = { $share } świata

solar-own-paths-memory = dokąd poszły własne ścieżki tej stacji · pamięć { $minutes } min

solar-n-storms = burze: { $n }

solar-clouds-legend = CHMURY { $time } · sprzed { $age } · { $channels } · { $storms } · błyskawice symulowane

solar-cme-eta = ETA { $eta } (+{ $hours } h)

solar-cme-arrived = dotarł { $eta } ({ $hours } h temu)

solar-cme-earth-directed = CME SKIEROWANY NA ZIEMIĘ { $time } · { $speed } km/s · { $when }{ $glancing }{ $estimated }

setup-mode-setup = Ustawienia { $mode }

setup-transmits-as = Nadaje jako { $call }

setup-decimal-degrees = Stopnie dziesiętne, ujemne dla { $hemisphere }. Wklej je prosto z mapy.

amp-unreliable-at-swr = { $meters } NIEWIARYGODNE PRZY TYM SWR

amp-lower-drive-first = Najpierw zmniejsz wysterowanie: { $drive } W przesterowałoby wzmacniacz w torze (jego limit to { $limit } W).

amp-live-value = na żywo { $value } { $unit }

amp-tripped = ZADZIAŁAŁO ZABEZPIECZENIE{ $why }

decodes-decodes = DEKODOWANIA

decodes-adif = ADIF

decodes-sort = Sortuj

decodes-single-list = Jedna lista

decodes-every-decode-one-list-newest = Wszystkie dekodowania na jednej liście, najnowsza tura na górze, zamiast bloków tur parzystych/nieparzystych. Przyciski Sortuj porządkują wtedy całą listę, a nie każdą turę, a każdy wiersz ma czas swojej szczeliny — błękitny dla parzystej, złoty dla nieparzystej.

decodes-cq-only = Tylko CQ

decodes-only-stations-calling-cq-only = Tylko stacje wołające CQ — i tylko wywołania, na które możesz odpowiedzieć: kierunkowe CQ (DX, EU, JA, POTA, TEST …) jest pokazywane, gdy wskazuje Ciebie, i ukrywane, gdy wskazuje kogoś innego.

decodes-new-only = Tylko nowe

decodes-only-stations-would-new-entity = Tylko stacje, które byłyby nowe: kraj, pasmo, lokator albo znak

decodes-auto-tx-frq = Auto częst. TX

decodes-overridden-hold-tx-lift-hold = Nadpisane przez Trzymaj TX. Zwolnij trzymanie, żeby wybrać, jak ma się przesuwać częstotliwość nadawania.

decodes-hold-tx = Trzymaj TX

decodes-pin-transmit-tone-where-nothing =
    Przypnij ton nadawania tam, gdzie jest. Nic go nie przesuwa: ani odpowiadanie stacji, ani kolejka wywołań, ani wołanie CQ, ani kliknięcie dekodowania czy wodospadu. Wyłącz, żeby przesunąć, potem włącz ponownie.

    Jedynym wyjątkiem jest zmiana pasma, i to Twoje własne działanie: wraca z nią przesunięcie ostatnio ustawione na nowym paśmie, więc wartość z 60 m nie przechodzi na 20 m, a ta z 20 m na 60 m.

    Dla sytuacji, gdy pozwolenie jest węższe niż plan pasma — przy brytyjskiej częstotliwości 60 m 5357 kHz przydział kończy się na 5358,0, więc ton musi zostać poniżej 1000 Hz, a każdy z automatycznych mechanizmów wyprowadzi go poza pasmo między jedną relacją a następną.

decodes-type-transmit-offset-hz-then = Wpisz przesunięcie nadawania w Hz i naciśnij Enter. Gdy Twoje pozwolenie jest węższe niż plan pasma, cały zakres poniżej krawędzi jest do Twojego wyboru, więc nic tu nie jest podpowiadane.

decodes-clear-rx = {" "}WYCZYŚĆ RX{" "}

decodes-empty-decode-list-nothing-air = Opróżnij listę dekodowań. Nic, co jest na antenie, się nie zatrzymuje.

decodes-even = PARZ.

decodes-text = TEKST

decodes-dxcc = DXCC

decodes-band = PASMO

decodes-grid = LOK.

decodes-dupe = DUPL.

decodes-reply = ODP.

decodes-queued-click-remove = W kolejce — kliknij, żeby usunąć

decodes-work-station-after-current-one = Zrób tę stację po bieżącej

decodes-qsos-worked-since-sdroxide-was = QSO zrobione od uruchomienia sdroxide

decodes-qso-complete = ✓ QSO ZAKOŃCZONE

decodes-tx = ● TX

decodes-dxpedition-mode-transmit-frequency-held = Tryb DXpedycji. Częstotliwość nadawania jest trzymana poza połową pasma Foxa (poniżej 1000 Hz), dopóki Fox nie odpowie.

decodes-watchdog = WATCHDOG

decodes-transmitting-stopped-no-reply-no = Nadawanie zatrzymane: brak odpowiedzi i działania przez okres watchdoga. Wołaj CQ albo wybierz wiadomość, żeby wznowić.

decodes-well-inside-tolerance = Dobrze w granicach tolerancji.

decodes-no-active-qso-pick-decode = brak aktywnego QSO — wybierz dekodowanie, żeby odpowiedzieć, albo Wołaj CQ

decodes-ft8-engine-idle = Silnik FT8 bezczynny

decodes-being-worked = w trakcie łączności

decodes-clear = WYCZYŚĆ

decodes-no-messages = — brak wiadomości —

decodes-call-cq = {"  "}WOŁAJ CQ{"  "}

decodes-stop-qso = {" "}STOP QSO{" "}

decodes-stop-tx = {" "}STOP TX{" "}

decodes-free-text-13-chars = dowolny tekst (13 znaków)

decodes-send = WYŚLIJ

wefax-wefax = WEFAX

wefax-stop = {" "}■ STOP{" "}

wefax-end-chart-now-save-what = Zakończ mapę teraz i zapisz to, co dotarło

wefax-start = {" "}● START{" "}

wefax-start-chart-now-without-waiting = Zacznij mapę teraz, bez czekania na ton startu

wefax-phasing = fazowanie…

wefax-subcarrier-offset-1900-hz-tune = Przesunięcie podnośnej od 1900 Hz. Dostrój na mniej więcej zero: nośna faksu to 1500 Hz czarny do 2300 Hz biały, a odbiornik odstrojony o kilkaset herców obcina obraz do jednolitej czerni albo bieli.

wefax-auto-start = AUTO START

wefax-auto-stop = AUTO STOP

wefax-end-450-hz-stop-tone = Kończ na tonie stopu 450 Hz. Wyłącz, żeby nagrywać dalej stację, która wysyła kilka map jedna po drugiej.

wefax-phase = FAZA

wefax-slant = POCHYLENIE

wefax-sample-clock-trim-if-chart = Korekta zegara próbkowania. Jeśli mapa przechyla się w lewo, zwiększ to; w prawo — zmniejsz. Karta dźwiękowa odchylona o sto ppm przesuwa kwadransową mapę w bok o prawie całą linię.

wefax-view = WIDOK

wefax-scale-chart-panel-width = Dopasuj mapę do szerokości panelu

wefax-whole = CAŁOŚĆ

wefax-shrink-chart-until-all-view = Pomniejsz mapę, aż cała będzie widoczna naraz

wefax-half-size = Połowa rozmiaru

wefax-one-screen-pixel-per-fax = Jeden piksel ekranu na piksel faksu — przewijaj, żeby zobaczyć szczegóły

wefax-twice-size-scroll-move-around = Podwójny rozmiar; przewijaj, żeby poruszać się po mapie

wefax-height = WYSOKOŚĆ

wefax-stretch-picture-vertically-chart-came = Rozciągnij obraz w pionie. Mapa, która wyszła ściśnięta albo rozciągnięta, jest zwykle dekodowana z niewłaściwą szybkością linii — to czyni ją czytelną, a przyciski LPM naprawiają to porządnie. Kliknij dwukrotnie, żeby wpisać wartość.

wefax-reset = RESETUJ

wefax-back-picture-s-own-proportions = Powrót do własnych proporcji obrazu

wefax-follow = ŚLEDŹ

wefax-keep-newest-lines-view-scrolling = Trzymaj najnowsze linie w widoku. Przewinięcie w górę to wyłącza, żebyś mógł przeczytać to, co już dotarło; przewinięcie z powrotem na dół włącza ponownie.

wefax-saved = ZAPISANE

wefax-path = ŚCIEŻKA

wefax-reading-radio-s-charts = Wczytuję mapy radia…

wefax-finished-charts-collect-here = Tu zbierają się gotowe mapy.

wefax-delete-chart = Usuń tę mapę

wefax-loading = wczytuję…

wefax-stations = STACJE

wefax-broadcast-radiofax-schedules-picking-one = Rozkłady nadawania radiofaksu — wybór jednego stroi częstotliwość i ustawia jego szybkość linii

wefax-frequencies-are-published-carrier-dial = Częstotliwości to publikowana nośna; częstotliwość strojenia idzie 1,9 kHz poniżej, co jest robione za Ciebie. Rozkłady się zmieniają, a stacje zamykają — traktuj to jako miejsce, od którego zacząć szukać, a nie jako rozkład jazdy.

wefax-delete-chart-store = Usuń tę mapę z magazynu

wefax-newer = ◀ NOWSZA

wefax-chart-received-after-one = Mapa odebrana po tej

wefax-older = STARSZA ▶

wefax-chart-received-before-one = Mapa odebrana przed tą

wefax-no-longer-store = już nie ma jej w magazynie

wefax-loading-full-size = wczytuję pełny rozmiar…

wefax-save = ZAPISZ

wefax-save-copy-chart-computer = Zapisz kopię tej mapy na tym komputerze

wefax-sure = NA PEWNO?

wefax-click-again-delete-chart-good = Kliknij ponownie, żeby usunąć tę mapę na dobre

wefax-delete = USUŃ

wefax-file-chart-was-saved = Plik, do którego zapisano tę mapę

aprs-starting-aprs-modem = uruchamiam modem APRS…

aprs-aprs = APRS

aprs-no-callsign = brak znaku

aprs-nothing-will-transmitted-no-beacon = Nic nie będzie nadawane — ani beacon, ani wiadomość, ani nawet potwierdzenie — dopóki ta stacja nie ma znaku. Ustaw go w Ustawienia → Ogólne albo osobny znak APRS z SSID w USTAWIENIACH APRS.

aprs-no-position = brak pozycji

aprs-beacon-needs-somewhere-report-fill = Beacon musi mieć co zgłaszać. Wpisz swój lokator w Ustawienia → Ogólne albo podaj współrzędne w USTAWIENIACH APRS.

aprs-setup = USTAWIENIA

aprs-callsign-symbol-digipeater-path-position = Znak, symbol, ścieżka digipeaterów, pozycja i beacon

aprs-how-often-beacon-your-position = Jak często nadawać pozycję bez obsługi. `off` — domyślnie — nigdy nie nadaje beacona: wybranie trybu nie może wprowadzić stacji na antenę. Trzydzieści minut to zwyczaj dla stacji stałej, częściej dla ruchomej, a każdy beacon to czyjś czas na kanale.

aprs-beacon = {" "}BEACON{" "}

aprs-station-has-no-callsign-see = Ta stacja nie ma znaku — zobacz ostrzeżenie po lewej.

aprs-station-has-no-position-report = Ta stacja nie ma pozycji do zgłoszenia — zobacz ostrzeżenie po lewej.

aprs-send-one-position-report-now = Wyślij teraz jeden raport pozycji, bez czekania na odstęp. Czeka na wolny kanał jak wszystko inne.

aprs-stations = STACJE

aprs-nothing-heard-yet = jeszcze nic nie słychać

aprs-heard-direct = słyszana bezpośrednio

aprs-two-characters-station-sent-say = Dwa znaki, które stacja wysłała, żeby powiedzieć, czym jest

aprs-killed = USUNIĘTY

aprs-station-put-object-here-has = Stacja, która umieściła tu ten obiekt, go anulowała

aprs-sender-deliberately-reported-square-rather = Nadawca celowo zgłosił kwadrat zamiast punktu. Mapa rysuje kwadrat.

aprs-digipeaters-last-frame-came-through = Digipeatery, przez które przeszła ostatnia ramka. `*` oznacza ten, który faktycznie ją powtórzył.

aprs-message = {" "}WIADOMOŚĆ{" "}

aprs-address-message-box-station = Zaadresuj pole wiadomości do tej stacji

aprs-center = {" "}ŚRODEK{" "}

aprs-put-station-middle-map-double = Umieść tę stację na środku mapy. Kliknij mapę dwukrotnie, żeby oddać widok automatycznemu dopasowaniu.

aprs-channel = KANAŁ

aprs-messages = WIADOMOŚCI

aprs-frames-arrived-failed-their-check = Ramki, które dotarły i nie przeszły sumy kontrolnej — kolizja, zanik albo sygnał za słaby do odczytu. Licznik rosnący przy braku dekodowań oznacza, że modem *słyszy* kanał: sprawdź miernik poziomu i otwórz blokadę szumów radia.

aprs-frames-read-cleanly-off-channel = Ramki odczytane czysto z kanału, które nie były APRS — czyjaś sesja packet albo format, którego ta wersja nie dekoduje.

aprs-every-frame-channel-arrived-other = Każda ramka na kanale, tak jak przyszła — łącznie z ruchem innych i wszystkim, czego dekoder nie mógł odczytać.

aprs-nothing-channel-yet = jeszcze nic na kanale

aprs-no-messages = Brak wiadomości.

aprs-waiting-channel = czeka na kanał

aprs-sent-retried-still-waiting-acknowledged = wysłana i powtórzona, wciąż czeka na potwierdzenie

aprs-air-waiting-acknowledged = nadana, czeka na potwierdzenie

aprs-acknowledged-far-end = potwierdzona przez drugą stronę

aprs-refused-far-end-not-retried = odrzucona przez drugą stronę — bez powtórzeń

aprs-no-ack = brak potw.

aprs-no-answer-after-every-retry = brak odpowiedzi po wszystkich powtórzeniach

aprs-send = {" "}WYŚLIJ{" "}

aprs-station-has-no-callsign-so = Ta stacja nie ma znaku, więc nic nie może być nadane. Ustaw go w Ustawienia → Ogólne albo osobny znak APRS z SSID w USTAWIENIACH APRS.

aprs-needs-station-address-something-say = Potrzebna jest stacja, do której adresujesz, i treść.

aprs-send-keep-retrying-until-far = Wyślij i powtarzaj, aż druga strona potwierdzi. Wiadomości to jedyna rzecz na tym kanale, na którą się odpowiada.

aprs-busy = ZAJĘTY

aprs-stations-heard-still-inside-window = Stacje usłyszane i wciąż mieszczące się w oknie ustawionym w Ustawieniach APRS oraz to, czy inna stacja jest właśnie na kanale. Nic nie będzie kluczowane, gdy jest zajęty.

aprs-tx = ● TX

aprs-over-progress-frames-waiting-channel = Trwająca relacja, ramki czekające na zwolnienie kanału albo czas do następnego zaplanowanego beacona.

aprs-audio-reaching-modem-flat-means = Dźwięk docierający do modemu. Płasko oznacza, że nic w ogóle nie przychodzi — sprawdź, czy wyjście danych radia to to, którego słucha sdroxide. Świeci na zielono, gdy modem słyszy nośną.

vdl2-starting-vdl2-decoder = uruchamiam dekoder VDL2…

vdl2-aircraft-datalink = łącze danych samolotów

vdl2-tune-middle-vdl2-group-decoder = Dostrój na środek grupy VDL2. Własne okno dekodera przesuwa się stamtąd, żeby objąć tyle z czternastu kanałów, ile sięga odbiornik.

vdl2-setup = USTAWIENIA

vdl2-which-channels-listen-how-hard = Których kanałów słuchać, jak silna musi być paczka i ile logu trzymać

vdl2-save-vdl2-message-log-file = Zapisz log wiadomości VDL2 do pliku

vdl2-vdl2-channel = Kanał VDL2

vdl2-messages = WIADOMOŚCI

vdl2-address-flight-registration-label = adres, lot, rejestracja albo etykieta

vdl2-held = ZATRZYMANY

vdl2-hold = ZATRZYMAJ

vdl2-hold-message-log-where-so = Zatrzymaj log wiadomości w miejscu, żeby dało się przeczytać jedną bez tego, że następna transmisja wypycha ją w górę ekranu. Dekoder działa dalej, a liczniki idą; puszczenie pokazuje wszystko, co w międzyczasie przyszło.

vdl2-nothing-decoded-yet = jeszcze nic nie zdekodowano

vdl2-nothing-matches-filter = nic nie pasuje do filtra

vdl2-stations = STACJE

vdl2-nobody-heard-yet = jeszcze nikogo nie słychać

vdl2-vdl2-setup = Ustawienia VDL2

vdl2-channels = Kanały

vdl2-every-25-khz-slot-136 = Każdy kanał 25 kHz od 136,650 do 136,975 MHz. Każdy ma własny konwerter w dół, wszystkie w tym samym oknie odbiornika. Wyłączenie jednego oszczędza trochę czasu procesora; nie czyni pozostałych bardziej czułymi.

vdl2-burst-threshold = Próg paczki

vdl2-above-each-channel-s-own = powyżej własnego poziomu szumu każdego kanału

vdl2-lower-catches-weaker-transmissions-costs = Niżej łapie słabsze transmisje i zużywa czas procesora na szum; wyżej je gubi. Poziom szumu jest uczony dla każdego kanału osobno, a zmiana tutaj go nie wyrzuca.

vdl2-keep-log = Trzymaj w logu

vdl2-track-most = Śledź najwyżej

vdl2-longest-silent-go-first = najdłużej milczące odpadają pierwsze

vdl2-forget-station-after = Zapomnij stację po

vdl2-nothing-heard = bez żadnego odbioru od niej

vdl2-show-unread-payloads = Pokazuj nieodczytane zawartości

vdl2-hex = jako hex

vdl2-frames-carrying-x-25-clnp = Ramki niosące X.25, CLNP albo aplikacje łącza danych powyżej nich. SDRoxide je nazywa i pokazuje bajty zamiast je czytać, a ukrycie ich ukryłoby, jak duża część ruchu to jest.

vdl2-registration = Rejestracja

vdl2-flight = Lot

vdl2-label = Etykieta

vdl2-block = Blok

vdl2-sequence = Sekwencja

vdl2-mode = Tryb

vdl2-more-blocks-follow = następują kolejne bloki

vdl2-check = Kontrola

vdl2-message-crc-good = CRC wiadomości poprawne

vdl2-message-crc-not-checked = CRC wiadomości nie sprawdzane

vdl2-parity = Parzystość

vdl2-link-control-no-payload = sterowanie łączem, bez zawartości

vdl2-name = NAZWA

vdl2-addr = ADRES

vdl2-type = TYP

vdl2-msgs = WIAD.

cw-tone-being-copied-tone-transmitted = Ton odbierany i ton nadawany — w CW to ta sama częstotliwość. Kliknij wodospad, żeby przesunąć go na sygnał.

cw-down-10-hz = W dół o 10 Hz

cw-up-10-hz = W górę o 10 Hz

cw-qrg-main-readout-tuning-line = QRG: główny odczyt i linia strojenia są na częstotliwości łączności. Kliknij, żeby zamiast tego pokazać częstotliwość radia, o wysokość sidetone niżej — to, co pokazuje większość radiów.

cw-put-main-readout-tuning-line =
    Ustaw główny odczyt i linię strojenia na sygnale, a nie na częstotliwości radia, żeby pokazana częstotliwość była tą, którą podaliby obaj operatorzy, a linia strojenia stała na środku pasma przepustowego. Strojenie się nie zmienia; ruszają się tylko liczby.

    Kliknięcie sygnału ustawia go na kursorze tylko tak dokładnie, jak pozwala krok kliknięcia — Sterowanie → zaokrąglanie przy strojeniu kliknięciem, domyślnie 10 Hz. Gruby krok zostawia sygnał obok tonu nawet o połowę kroku, a odczyt to pokaże.

cw-sending-speed-read-off-signal = Szybkość nadawania odczytana z sygnału

cw-signal-noise-500-hz-same = Stosunek sygnału do szumu w 500 Hz — ta sama liczba, którą podaje raport

cw-how-far-off-cursor-signal = Jak daleko od kursora jest naprawdę sygnał. Dekoder za nim podąża; pasmo przepustowe nie, więc przesuń kursor, jeśli odstęp rośnie.

cw-listening = — słucham —

cw-tx = ● TX

cw-nothing-copied-yet = — jeszcze nic nie odebrano —

cw-key-send-characters-you-send = Kluczuj, żeby nadawać — tu pojawiają się znaki, które wysyłasz.

cw-type-line-return-sends = Wpisz wiersz, Enter go wysyła…

cw-type-here-send = Pisz tutaj, żeby nadawać…

cw-key = {" "}KLUCZ ●{" "}

cw-key-2 = {" "}KLUCZ{" "}

cw-hold-key-bound-cw-straight = Trzymaj klawisz przypisany do klucza sztorcowego CW — domyślnie spacja, a dowolny inny w Ustawienia → Sterowanie — jako klucz sztorcowy: wciśnięty, gdy jest trzymany, puszczony po zwolnieniu, zamiast pisania tekstu. Pole nadawania jest wtedy zablokowane, a cały kluczownik oddany klawiszowi: tekst czekający w kolejce jest porzucany.

    Żeby kluczować ręcznie, ustaw kluczowanie CW na „Karta dźwiękowa (MCW)” w Ustawienia → Radio. Radio jest wtedy trzymane na wstędze, a własny sidetone kluczownika jest nadawany jako dźwięk — tą drogą idzie klucz sztorcowy.

cw-watchdog = WATCHDOG

cw-straight-key-was-held-down = Klucz sztorcowy był wciśnięty za długo — zgubione puszczenie, a nie ręka — więc nośna została zdjęta, a nadawanie wyłączone. Naciśnij klawisz ponownie, żeby kontynuować.

cw-tx-2 = {"  "}TX WŁ.{"  "}

cw-tx-3 = {"   "}TX{"   "}

cw-send-what-box-now-without = Wyślij to, co jest teraz w polu, bez czekania na Enter

cw-hold-key-down-between-characters = Trzymaj nadajnik między znakami, żeby nic wpisanego nie czekało

cw-call-cq = {" "}WOŁAJ CQ{" "}

cw-nocall = BRAK ZNAKU

cw-clear = {" "}WYCZYŚĆ{" "}

cw-stop-sending-drop-whatever-has = Przestań nadawać i porzuć to, co jeszcze nie wyszło. Przy włączonym kluczu sztorcowym znika z tym też odczyt tego, co wykluczowałeś.

cw-sidetone = SIDETONE

cw-play-keyed-tone-through-computer = Odtwarzaj kluczowany ton także przez głośniki tego komputera, żebyś słyszał, co nadajesz. W `Karta dźwiękowa (MCW)` ton idzie do radia i nigdzie indziej, więc bez tego nadajesz w ciszy. Wyłącz tam, gdzie robi to już własny podsłuch radia albo odbiór z eteru.

cw-hold-what-typed-until-return = Trzymaj to, co wpisane, do Entera, a potem wyślij cały wiersz naraz, zamiast kluczować każdy znak przy wpisywaniu. Warto w transceiverze, który sam kluczuje z tekstu, gdzie każde przekazanie do jego kluczownika to kolejny cykl nadawanie-odbiór.

cw-cw-messages = WIADOMOŚCI CW

cw-clear-rx = {" "}WYCZYŚĆ RX{" "}

cw-empty-receive-window-straight-key = Opróżnij okno odbioru i odczyt klucza sztorcowego. Nic, co jest na antenie, się nie zatrzymuje.

cw-lock = LOCK

cw-decode-speed-set-here-instead = Dekoduj z szybkością ustawioną tutaj zamiast odczytywać ją z sygnału. Pomaga przy sygnale za słabym, żeby wyszukiwanie szybkości się ustaliło.

cw-farnsworth-send-characters-full-speed = Farnsworth: wysyłaj znaki z pełną szybkością, a wydłużaj tylko przerwy między nimi, żeby było słychać właściwy rytm, a znaki przychodziły na tyle wolno, żeby je zapisać.

cw-off-normal-spacing = Wył. — normalne odstępy

cw-keying-speed = Szybkość kluczowania

cw-idle-0 = BEZCZ. 0

cw-how-long-transmit-held-after = Jak długo nadawanie jest trzymane po ostatnim znaku albo po puszczeniu klucza sztorcowego, zanim nośna zniknie. Dłużej przykrywa przerwy wolno piszącego; krócej szybciej zwalnia częstotliwość; Wył. zdejmuje ją, gdy tylko wyjdzie wszystko z kolejki.

cw-off-drop-once = Wył. — zdejmij od razu

textmodem-tune-down-10-hz = Dostrój w dół o 10 Hz

textmodem-tune-up-10-hz = Dostrój w górę o 10 Hz

textmodem-tx = ● TX

textmodem-listening = — słucham —

textmodem-type-line-return-sends = Wpisz wiersz, Enter go wysyła…

textmodem-type-here-transmit = Pisz tutaj, żeby nadawać…

textmodem-tx-2 = {"  "}TX WŁ.{"  "}

textmodem-tx-3 = {"   "}TX{"   "}

textmodem-call-cq = {" "}WOŁAJ CQ{" "}

textmodem-nocall = BRAK ZNAKU

textmodem-clear = {" "}WYCZYŚĆ{" "}

textmodem-hold-what-typed-until-return = Trzymaj to, co wpisane, do Entera, a potem wyślij cały wiersz naraz, zamiast puszczać każdy znak na antenę przy wpisywaniu. Pozwala przeczytać i poprawić wiersz, zanim cokolwiek z niego wyjdzie.

textmodem-messages = WIADOMOŚCI

textmodem-hell = HELL

textmodem-contrast = Kontrast

textmodem-harder-softer-dots-redraws-whole = Twardsze albo miększe kropki — przerysowuje cały pasek

textmodem-width = Szerokość

textmodem-t-2row = {" "}2RZĘDY{" "}

textmodem-draw-every-column-twice-stacked = Rysuj każdą kolumnę dwa razy, jedna nad drugą. Hell nie ma synchronizacji pionowej, więc to zachowuje jedną pełną, czytelną kopię tekstu niezależnie od fazy.

textmodem-rev = {" "}ODWR.{" "}

textmodem-reverse-video-light-dots-dark = Odwrócone kolory — jasne kropki na ciemnym papierze

textmodem-clear-rx = {" "}WYCZYŚĆ RX{" "}

textmodem-hold-channel-idle-sends-blank = Trzymaj kanał: bezczynność wysyła pusty papier, więc pasek się przewija

textmodem-hold-what-typed-until-return-2 = Trzymaj to, co wpisane, do Entera, a potem wyślij cały wiersz naraz, zamiast malować każdy znak na pasku przy wpisywaniu. Poprawka wpisana na żywo jest już na papierze; zrobiona przed Enterem nigdy się na nim nie znalazła.

textmodem-shift = Shift

textmodem-shift-5-hz = Shift −5 Hz

textmodem-shift-5-hz-2 = Shift +5 Hz

textmodem-baud = Baud

textmodem-reverse-swap-mark-space-needed = Odwróć: zamień mark i space. Potrzebne, gdy sygnał jest odbierany na przeciwnej wstędze niż ta, na której był nadany, co odwraca tony.

textmodem-track-tuning-error-automatically-instead = Śledź błąd strojenia automatycznie, zamiast trzymać się kursora.

textmodem-tones = Tony

textmodem-mode = Tryb

textmodem-off-keyed = kluczowanie wł./wył.

ais-starting-ais-decoder = uruchamiam dekoder AIS…

ais-tune-between-two-ais-channels = Dostrój między dwa kanały AIS — 161,975 (AIS 1, morski 87B) i 162,025 (AIS 2, 88B). Częstotliwość idzie na środek, bo tam nic nie nadaje, więc szpilka DC odbiornika zero-IF nie trafia w żaden.

ais-setup = USTAWIENIA

ais-channels-timeouts-trail-length-how = Kanały, czasy wygasania, długość śladu i jak daleko sięgają wektory

ais-vessels = STATKI

ais-nothing-heard-yet = jeszcze nic nie słychać

ais-virtual-nothing-there = wirtualny — nic tam nie ma

ais-position-stale = pozycja nieaktualna

ais-search-rescue-transmitter-man-overboard = nadajnik poszukiwawczo-ratowniczy, radiopława „człowiek za burtą” albo EPIRB AIS

ais-call-sign = znak wywoławczy

ais-station-time = czas stacji

ais-dgnss = {" "}(DGNSS)

ais-first-heard = pierwszy odbiór

ais-center = ŚRODEK

ais-put-vessel-middle-chart = Umieść ten statek na środku mapy

ais-last-message-station-nmea-sentences = Ostatnia wiadomość od tej stacji jako zdania NMEA, które odbiornik wysłałby dalej. Wklej je do dowolnego innego dekodera AIS, żeby sprawdzić, co zrobił z nich sdroxide.

ais-ais-setup = Ustawienia AIS

ais-channels = Kanały

ais-drop-chart-after = Usuń z mapy po

ais-without-position-report = bez raportu pozycji

ais-five-minutes-default-not-ads = Domyślnie pięć minut, a nie dziesięć sekund jak w ADS-B: statek na kotwicy zgłasza się raz na trzy minuty, a krótsze okno wyczyściłoby większość portu między dwoma całkiem dobrymi raportami. Po tym czasie statek znika z mapy, a jego wiersz szarzeje — nie blednie, bo przygaszony symbol na starej pozycji to nadal twierdzenie o tym, gdzie jest statek, tym samym tuszem co prawdziwe.

ais-drop-list-after = Usuń z listy po

ais-nothing-heard-all = bez żadnego odbioru

ais-message-carrying-ship-s-name = Wiadomość z nazwą statku przychodzi co sześć minut, więc krótkie okno listy wyrzuca statki tuż przed tym, jak powiedzą, jak się nazywają.

ais-trail-length = Długość śladu

ais-history-behind-each-target = historii za każdym celem

ais-minutes-rather-than-points-because = W minutach, a nie w punktach, bo częstość raportów AIS obejmuje dwa rzędy wielkości: stała liczba to byłoby osiemdziesiąt sekund promu i dwie godziny tankowca na kotwicy, narysowane tak samo. Zero wyłącza ślady.

ais-speed-vector = Wektor prędkości

ais-how-far-ahead-vector-reaches = jak daleko do przodu sięga wektor

ais-slot-threshold = Próg szczeliny

ais-above-channel-s-learned-noise = powyżej wyuczonego poziomu szumu kanału

ais-track-most = Śledź najwyżej

ais-vessels-2 = {" "}statków

ais-ais-receive-only-here-always = AIS jest tutaj tylko do odbioru i zawsze będzie: to służba bezpieczeństwa życia, a wprowadzanie do niej fałszywego ruchu statków nie jest czymś, co obejmuje pozwolenie.

ais-fill-my-grid-digimode-setup = Wpisz Mój lokator w ustawieniach trybów cyfrowych, żeby mieć odległości i namiary, i żeby mapa kadrowała się wokół Ciebie, a nie wokół tego, co najdalej.

ais-name = NAZWA

ais-mmsi = MMSI

ais-type = TYP

qo100-receiver-cannot-reach-10489-750 = Ten odbiornik sam nie sięga 10489,750 MHz — najpierw ustaw przesunięcie LNB/konwertera (Ustawienia ▸ Radio)

qo100-run-fast-spectral-tracker-every = Uruchom szybkie śledzenie widmowe: co sekundę szukaj w oknie parkowania dwóch symetrycznych listków beacona i podawaj, gdzie jest nośna

qo100-telemetry = TELEMETRIA

qo100-also-run-ao-40-uncoded = Uruchom też dekoder niekodowanych ramek AO-40 — słowo synchronizacji, CRC i tekst telemetrii — z odczytem krok po kroku (nośna → synchronizacja → CRC), jak daleko dochodzi każde przejście

qo100-auto = AUTO

qo100-auto-correct-let-tracker-adjust = Automatyczna korekta: pozwól śledzeniu samemu poprawiać przesunięcie konwertera/LNB — powolna pętla zamknięta, która przy czystym i stabilnym oszacowaniu dosuwa beacon z powrotem na 10489,750 MHz i trzyma go tam, gdy LNB dryfuje. Za każdym razem ponownie otwiera odbiornik SDR.

qo100-narrower-search-smaller-slice = Węziej — szukaj w mniejszym wycinku

qo100-wider-when-beacon-isn-t = Szerzej — gdy beacon nie jest znaleziony przy obecnej szerokości

qo100-clear-mark = usuń znacznik

qo100-drop-hand-placed-beacon-mark = Usuń ręcznie postawiony znacznik beacona i wróć do własnego odczytu dekodera

qo100-lo = dół −

qo100-lo-2 = dół +

qo100-hi = góra −

qo100-hi-2 = góra +

qo100-radio-s-own-tuning-range = Własny zakres strojenia tego radia nie sięga 10489,750 MHz — potrzebne jest przesunięcie LNB/konwertera (Ustawienia ▸ Radio ▸ Konwerter), zanim to okno będzie mogło cokolwiek zrobić.

qo100-open-settings-radio = Otwórz Ustawienia ▸ Radio

qo100-tune-10489-750-mhz = Dostrój na 10489,750 MHz

qo100-tip-if-you-can-see = wskazówka: jeśli widzisz beacon na pasku, ale nie chce się zsynchronizować, kliknij go dwukrotnie — to oznacza go jako 10489,750 MHz i pozwala ZASTOSUJ skorygować do niego

qo100-tracker = ŚLEDZENIE

qo100-no-twin-lobe-shape-parking = brak kształtu dwóch listków w oknie parkowania

qo100-shape = KSZTAŁT

qo100-drift = DRYF

qo100-need-longer-run-estimates = — (potrzeba dłuższej serii oszacowań)

qo100-cycles = CYKLE

qo100-receiver = ODBIORNIK

qo100-target = CEL

qo100-measured = ZMIERZONE

qo100-clicked = {"  "}(kliknięte)

qo100-tracker-2 = {"  "}(śledzenie)

qo100-not-locked-yet = jeszcze nie zsynchronizowany

qo100-converter-offset = PRZESUNIĘCIE KONWERTERA

qo100-decode = DEKODOWANIE

qo100-decode-filling-first-frame-buffer = DEKODOWANIE — wypełniam pierwszy bufor ramki…

qo100-decode-off-turn-telemetry-chip = DEKODOWANIE — wyłączone. Włącz przycisk TELEMETRIA (górny rząd), żeby zobaczyć odczyt nośna → synchronizacja → CRC.

qo100-apply-correction = {" "}ZASTOSUJ KOREKTĘ{" "}

qo100-write-converter-lnb-offset-puts = Zapisz przesunięcie konwertera/LNB, które stawia beacon z miejsca kliknięcia na 10489,750 MHz, i otwórz ponownie odbiornik — ta sama krótka przerwa, co przy Ustawienia ▸ Radio ▸ Zastosuj

qo100-write-converter-lnb-offset-puts-2 = Zapisz przesunięcie konwertera/LNB, które stawia oszacowanie śledzenia na 10489,750 MHz, i otwórz ponownie odbiornik — ta sama krótka przerwa, co przy Ustawienia ▸ Radio ▸ Zastosuj

qo100-waiting-second-crc-valid-frame = Czekam na drugą ramkę z poprawnym CRC, zanim zaproponuję zapis — jedna synchronizacja może być przypadkowym trafieniem

qo100-write-corrected-converter-lnb-offset = Zapisz poprawione przesunięcie konwertera/LNB i otwórz ponownie odbiornik — krótka przerwa, ta sama co przy Ustawienia ▸ Radio ▸ Zastosuj

qo100-starting = uruchamiam…

qo100-searching-first-window-fills-after = szukam — pierwsze okno wypełnia się po około 24 s, potem się powtarza

js8-multi = MULTI

js8-decode-every-js8-speed-not = Dekoduj wszystkie szybkości JS8, nie tylko tę, którą nadajesz. Cztery szybkości dzielą podpasmo i są czterema różnymi przebiegami, więc bez tego stacja na innej szybkości jest niewidoczna — a wymiana między dwiema szybkościami w ogóle nie może się odbyć. Kosztuje około czterech razy więcej procesora przy odbiorze.

js8-hb-auto = HB AUTO

js8-turbo-does-not-beacon-local = Turbo nie nadaje beacona — to szybkość lokalna i na UKF

js8-beacon-your-callsign-grid-every = Nadawaj swój znak i lokator co 15 minut

js8-until-next-heartbeat = Do następnego heartbeatu

js8-tx = ● TX

js8-heard = SŁYSZANE

js8-nothing-heard-yet = — jeszcze nic nie słychać —

js8-dxcc = DXCC

js8-band = PASMO

js8-grid = LOK.

js8-dupe = DUPL.

js8-reply = ODP.

js8-no-messages = — brak wiadomości —

js8-cq = {" "}CQ{" "}

js8-hb = {" "}HB{" "}

js8-clear = {" "}WYCZYŚĆ DO{" "}

js8-forget-selected-station-composer-goes = Zapomnij wybraną stację — edytor wraca do @ALLCALL

js8-already-addressing-allcall = Już adresowane do @ALLCALL

js8-stop = {" "}STOP{" "}

js8-send = {" "}WYŚLIJ{" "}

js8-message = Wiadomość…

logbook-logbook = DZIENNIK

logbook-new-entry = + NOWY WPIS

logbook-adif = ADIF

logbook-import = IMPORTUJ

logbook-import-qsos-adif-adi-adif = Importuj QSO z pliku ADIF (.adi albo .adif)

logbook-new-qso = NOWE QSO

logbook-edit-qso = EDYTUJ QSO

logbook-call = Znak

logbook-lookup = SZUKAJ

logbook-look-up-name-qth-grid = Wyszukaj imię / QTH / lokator

logbook-grid = Lokator

logbook-freq-mhz = Częst. MHz

logbook-mode = Tryb

logbook-rst-sent = RST nadany

logbook-rst-rcvd = RST odebrany

logbook-name = Imię

logbook-state = Stan/woj.

logbook-country = Kraj

logbook-date-utc = Data UTC

logbook-time = Czas

logbook-pwr-w = Moc W

logbook-contest = Zawody

logbook-s-sent = Nr nad.

logbook-s-rcvd = Nr odb.

logbook-comment = Komentarz

logbook-save = {" "}ZAPISZ{" "}

logbook-cancel = ANULUJ

logbook-lotw = LoTW ✓

logbook-eqsl = eQSL ✓

logbook-card = karta ✓

logbook-lotw-2 = LoTW ↑

logbook-eqsl-2 = eQSL ↑

logbook-qrz = QRZ ↑

logbook-hamqth = HamQTH ↑

logbook-club-log = Club Log ↑

logbook-wavelog = Wavelog ↑

logbook-delete-entry = Usuń ten wpis

logbook-edit = EDYTUJ

logbook-upload-qso-configured-logs = Wyślij to QSO do skonfigurowanych logów

logbook-no-qsos-yet-run-ft8 = jeszcze brak QSO — uruchom FT8/FT4 albo dodaj wpis ręcznie

adsb-starting-ads-b-decoder = uruchamiam dekoder ADS-B…

adsb-ads-b = ADS-B

adsb-t-1090-mhz-mode-s = 1090 MHz Mode S

adsb-tune-receiver-1090-000-mhz = Dostrój odbiornik na 1090,000 MHz, światowy downlink ADS-B. Jest tylko jeden kanał.

adsb-setup = USTAWIENIA

adsb-timeouts-trail-length-how-far = Czasy wygasania, długość śladu i jak daleko sięgają wektory prędkości

adsb-aircraft = SAMOLOTY

adsb-nothing-heard-yet = jeszcze nic nie słychać

adsb-ground = na ziemi

adsb-position-stale = pozycja nieaktualna

adsb-gnss-altitude = wysokość GNSS

adsb-ground-speed = prędkość względem ziemi

adsb-vertical-rate = prędkość pionowa

adsb-first-heard = pierwszy odbiór

adsb-center = ŚRODEK

adsb-put-aircraft-middle-map = Umieść ten samolot na środku mapy

adsb-last-frame-accepted-aircraft = Ostatnia przyjęta ramka od tego samolotu

adsb-ads-b-setup = Ustawienia ADS-B

adsb-drop-map-after = Usuń z mapy po

adsb-without-position-report = bez raportu pozycji

adsb-past-aircraft-comes-off-map = Po tym czasie samolot znika z mapy, a jego wiersz szarzeje. Nie blednie: przygaszony kwadrat na starej pozycji to nadal twierdzenie o tym, gdzie jest samolot, tym samym tuszem co prawdziwe.

adsb-drop-list-after = Usuń z listy po

adsb-nothing-heard-all = bez żadnego odbioru

adsb-trail-length = Długość śladu

adsb-points = {" "}punktów

adsb-history-dots-behind-each-target = kropki historii za każdym celem

adsb-speed-vector = Wektor prędkości

adsb-how-far-ahead-leader-line = jak daleko do przodu sięga linia wiodąca

adsb-one-minute-usual-radar-convention = Jedna minuta to zwykła konwencja radarowa: linia jest dokładnie tak długa jak odległość, którą samolot pokonuje w tym czasie, więc dwie równe linie to dwie równe prędkości przy każdym powiększeniu. Zero je wyłącza.

adsb-track-most = Śledź najwyżej

adsb-aircraft-2 = {" "}samolotów

adsb-aircraft-ground-are-placed-against = Samoloty na ziemi są umieszczane względem własnej pozycji stacji — sygnał naziemny nie ma własnego jednoznacznego dekodowania — więc wpisz Mój lokator w ustawieniach trybów cyfrowych, jeśli pobliskie lotnisko nic nie pokazuje.

adsb-call = ZNAK

adsb-icao = ICAO

drm-waiting-receiver = czekam na odbiornik…

drm-not-drm-set-mode-drm = Nie w DRM. Ustaw tryb na DRM na cyfrowej stacji krótkofalowej — częstotliwość idzie na środek kanału, a nie na wstęgę.

drm-no-drm-signal-locked-decoder = Brak zsynchronizowanego sygnału DRM. Dekoder potrzebuje kilku sekund na czystej nośnej: DRM przeplata dane przez 400 ms albo 2 s, zanim cokolwiek da się odczytać.

drm-station-s-audio-codec-not = Kodek dźwięku tej stacji tutaj się nie dekoduje. xHE-AAC wymaga libfdk-aac w systemie — nie da się go wbudować, bo jego licencja i licencja tego programu są niezgodne. Zainstaluj go (Debian/Ubuntu: libfdk-aac2, Arch: libfdk-aac, macOS: brew install fdk-aac, Windows: libfdk-aac-2.dll obok sdroxide.exe) i uruchom ponownie. Wszystko inne na tym ekranie dekoduje się normalnie.

drm-quality = JAKOŚĆ

drm-last-minute = ostatnia minuta

drm-waiting-locked-signal = czekam na zsynchronizowany sygnał

drm-audio-frames-decoding-but-station = Ramki dźwięku się dekodują — ale kodeka tej stacji nie da się tu zdekodować

drm-audio-frames-decoding = Ramki dźwięku się dekodują

drm-samples-reaching-decoder = Próbki docierają do dekodera

drm-time = CZAS

drm-symbol-timing-recovered = Odzyskana synchronizacja symboli

drm-frame = RAMKA

drm-transmission-frames-found = Znalezione ramki transmisji

drm-fast-access-channel-what-transmission = Fast Access Channel — czym jest transmisja

drm-service-description-channel-what-services = Service Description Channel — czym są usługi

drm-audio = DŹWIĘK

drm-constellation = KONSTELACJA

drm-waiting-decoded-symbols = czekam na zdekodowane symbole

drm-sampled-across-frame = próbkowane w całej ramce

drm-whole-frame = cała ramka

drm-mode = TRYB

drm-robustness-mode-channel-width-ground = Tryb odporności i szerokość kanału. A jest dla ścieżki fali przyziemnej i niesie najwięcej; D dla mocno rozproszonej fali jonosferycznej i niesie najmniej.

drm-interleave = PRZEPLOT

drm-how-far-transmission-spreads-each = Jak bardzo transmisja rozkłada każdą ramkę w czasie. Długi przetrwa głębsze zaniki i odpowiednio dłużej się synchronizuje.

drm-protection = OCHRONA

drm-offset = PRZESUNIĘCIE

drm-residual-sample-clock-error-against = Pozostały błąd zegara próbkowania względem nadajnika. Duży i stały oznacza, że to wzorzec odbiornika jest odstrojony, a nie emisja.

drm-doppler = DOPPLER

drm-delay = OPÓŹNIENIE

drm-doppler-delay-spread-path-how = Rozrzut Dopplera i opóźnienia ścieżki — jak szybko się zmienia i jak daleko od siebie przychodzą jej echa.

drm-service = USŁUGA

drm-decode-service-multiplex = Dekoduj tę usługę z multipleksu

atchat-starting-atchat-net-station = uruchamiam stację sieci AtCHAT…

atchat-atchat = ATCHAT

atchat-net-multi-station-keyboard-file = SIEĆ — wiele stacji, klawiatura i pliki

atchat-net = {" "}W SIECI{" "}

atchat-net-click-leave-state-kept = W sieci — kliknij, żeby wyjść (stan jest zachowany; kliknij ponownie, żeby wrócić)

atchat-rejoin = {" "}WRÓĆ{" "}

atchat-off-net-click-rejoin = Poza siecią — kliknij, żeby wrócić

atchat-off-net = poza siecią

atchat-carrier = ● NOŚNA

atchat-another-station-transmitting-channel-busy = Inna stacja nadaje — kanał jest zajęty.

atchat-tx = ● TX

atchat-station-callsign-virtual-channel-address = Znak stacji i adres kanału wirtualnego

atchat-virtual-channel = KANAŁ WIRTUALNY

atchat-work-net-over-tcp-endpoint = Pracuj w sieci przez punkt końcowy TCP zamiast przez radio — pętla zgodna z channel_server do programowania bez radia. Wył. wprowadza stację na antenę.

atchat-roster = LISTA STACJI

atchat-nobody-heard-yet = jeszcze nikogo nie słychać

atchat-chat = {" "}CZAT{" "}

atchat-common-channel-lines-here-go = Wspólny kanał — wiersze stąd idą do wszystkich (ALL)

atchat-log = {" "}LOG{" "}

atchat-station-s-own-air-activity = Własna aktywność stacji na antenie — wybór stacji głównej, starzenie listy, powtórzenia ARQ

atchat-no-activity-logged-yet = Jeszcze brak zalogowanej aktywności.

atchat-no-messages-yet = Jeszcze brak wiadomości.

atchat-message-everyone-all = wiadomość do wszystkich (ALL)

atchat-send = {" "}WYŚLIJ{" "}

atchat-transfers = TRANSFERY

atchat-all = → ALL

atchat-sent-file-follows-active-chat = Wysyłany plik idzie do aktywnej karty czatu

atchat-send-file = {" "}WYŚLIJ PLIK{" "}

atchat-send-file-image-over-air = Wyślij plik albo obraz przez eter, blokowo z CRC i ARQ

atchat-nothing-flight = nic w drodze

atchat-images = OBRAZY

atchat-no-images-received = Nie odebrano obrazów.

rds-station = STACJA

rds-diagnostics = DIAGNOSTYKA

rds-which-programme-type-table-read = Według której tablicy typów programu czytać tę stację. RDS jest używany wszędzie poza Ameryką Północną; RBDS dodaje znak wywoławczy, który zapisuje kod identyfikacyjny stacji z USA. Auto podąża za rozszerzonym kodem kraju wysyłanym przez stację, a dopóki ten nie przyjdzie, nie odczyta znaku — zakresy identyfikatorów, które by czytał, są wspólne z kodami RDS dziewięciu krajów, więc wybierz RBDS, żeby nazwać stację, która nie wysyła kodu kraju.

rds-waiting-receiver = czekam na odbiornik…

rds-no-rds-station-not-every = Brak RDS na tej stacji. Nie każdy nadajnik go nadaje, a słaby może go nadawać, choć nie dociera.

rds-rds-only-carried-wfm-broadcast = RDS jest nadawany tylko na stacjach radiofonicznych WFM.

rds-holding = TRZYMAM

rds-block-sync-has-dropped-last = Synchronizacja bloków spadła — to ostatnia odczytana stacja.

rds-identity = IDENTYFIKATOR

rds-programme = PROGRAM

rds-described = OPISANY JAKO

rds-content = TREŚĆ

rds-music = Muzyka

rds-speech = Mowa

rds-traffic = DROGOWE

rds-announcement-air-now = komunikat teraz na antenie

rds-carried-station = nadawane przez tę stację

rds-not-carried = nie nadawane

rds-radio-text = RADIOTEKST

rds-station-clock = ZEGAR STACJI

rds-country-code = KOD KRAJU

rds-also = TAKŻE NA

rds-also-tagged = TAKŻE OZNACZONE

rds-sync = SYNCHR.

rds-no-sync = BRAK SYNCHR.

rds-blocks-failed-their-check-plus = Bloki, które nie przeszły kontroli, plus te, które korektor błędów musiał naprawić. Poprawki celowo liczą się jako błędy: rosnąca liczba to pierwszy znak, że stacja zaraz przestanie się dekodować.

rds-front-end-overloading = PRZESTEROWANIE ODBIORNIKA SDR

rds-converter-clipping-which-puts-distortion = Przetwornik obcina, co wprowadza zniekształcenia w cały multipleks — łącznie z podnośną danych 57 kHz. Zmniejsz wzmocnienie RF albo włącz tłumik: RDS pada mniej więcej decybel przed tym, zanim cokolwiek jest słychać, więc stacja, która brzmi idealnie, nadal może być o wiele za silna, żeby jej dane przetrwały.

rds-group-types = TYPY GRUP

rds-recent-groups-newest-last = OSTATNIE GRUPY — najnowsze na końcu

rds-nothing-decoded-yet = jeszcze nic nie zdekodowano

winlink-mail = POCZTA

winlink-abort = PRZERWIJ

winlink-stop-session-progress = Zatrzymaj trwającą sesję

winlink-connect = POŁĄCZ

winlink-compose = NAPISZ

winlink-connecting = łączę…

winlink-not-connected-yet = jeszcze nie połączono

winlink-loading = wczytuję…

winlink-date = DATA

winlink-from = OD

winlink-subject = TEMAT

winlink-no-subject = (bez tematu)

winlink-delete-message = Usuń tę wiadomość

winlink-arch = ARCH.

winlink-move-archive = Przenieś do archiwum

winlink-select-message = wybierz wiadomość

winlink-reply = ODPOWIEDZ

winlink-delete = USUŃ

winlink-to = Do

winlink-cc = DW

winlink-subject-2 = Temat

winlink-callsign-smtp-someone-example-org = Znak albo SMTP:ktos@example.org dla poczty internetowej. Kilka oddziel przecinkami.

winlink-file-outbox = DO SKRZYNKI NADAWCZEJ

winlink-discard = ODRZUĆ

winlink-filed-messages-go-out-next = wiadomości w skrzynce wyjdą przy następnej sesji

winlink-mail-log = LOG POCZTY

winlink-session-running = sesja trwa…

winlink-no-session-yet = jeszcze brak sesji

wspr-receptions = ODBIORY

wspr-save-wspr-reception-list-csv = Zapisz listę odbiorów WSPR jako CSV

wspr-wspr = WSPR

wspr-weak-signal-propagation-beacon = radiolatarnia propagacyjna słabych sygnałów

wspr-time-left-two-minute-slot = Czas pozostały w tej dwuminutowej szczelinie. Na jej końcu nagranie idzie do dekodera i zapada następna decyzja o nadawaniu.

wspr-tx = ● TX

wspr-decoding = dekoduję…

wspr-band = Pasmo

wspr-last-slot = Ostatnia szczelina

wspr-nothing-heard = nic nie słychać

wspr-receive-only = tylko odbiór

wspr-next-slot = Następna szczelina

wspr-waiting-radio-take-change = czekam, aż radio przyjmie zmianę…

wspr-hop-next = Następny skok

wspr-transmit = NADAWANIE

wspr-receive-only-2 = Tylko odbiór.

wspr-power = MOC

wspr-what-you-actually-radiate = to, co faktycznie wypromieniowujesz

wspr-goes-out-message-everyone-who = To idzie w wiadomości i każdy, kto Cię słyszy, ocenia według tego ścieżkę — więc zawyżona liczba tutaj psuje ich pomiary tak samo jak Twoje.

wspr-roam = WĘDRUJ

wspr-pick-different-offset-inside-200 = Wybieraj inne przesunięcie w oknie 200 Hz przy każdej transmisji. Taki jest zwyczaj: dwieście herców dzielonych przez wszystkich działa tylko wtedy, gdy nikt nie parkuje na środku. Wył. trzyma tam, gdzie jest kursor.

wspr-band-hop = SKAKANIE PASM

wspr-move-dial-band-band-between = Przenoś częstotliwość z pasma na pasmo między szczelinami, żeby jeden odbiornik próbkował całe widmo, a nie jeden jego wycinek. Kręcenie VFO samemu to wstrzymuje — naciśnij to dwa razy, żeby wznowić.

wspr-upload = WYSYŁANIE

wspr-send-what-station-decodes-wsprnet = Wysyłaj to, co dekoduje ta stacja, do wsprnet.org. Zgłaszanie tego, co słyszysz, sprawia, że odbiornik WSPR jest częścią sieci; nic nie nadaje.

wspr-who-heard-me = KTO MNIE SŁYSZAŁ

wspr-ask-wsprnet-org-every-few = Pytaj wsprnet.org co kilka minut, które stacje zdekodowały tę. WSPR nie ma żadnego potwierdzenia, więc to jedyny sposób, żeby radiolatarnia dowiedziała się czegokolwiek o swoim zasięgu.

wspr-bands = PASMA

wspr-none-selected-hopping-has-nowhere = nic nie wybrano — skakanie nie ma dokąd iść

wspr-set-your-callsign-grid-general = Przed nadawaniem ustaw swój znak i lokator na karcie Ogólne w Ustawieniach.

packet-monitor = MONITOR

packet-busy = ZAJĘTY

packet-frames-arrived-but-failed-their = Ramki, które dotarły, ale nie przeszły sumy kontrolnej — kolizja, zanik albo sygnał za słaby do odczytu.

packet-station-callsign-speed-tx-delay = Znak stacji, szybkość, opóźnienie TX, ścieżka digipeaterów, beacon i serwer KISS

packet-starting-packet-modem = uruchamiam modem packet…

packet-nothing-heard-yet = jeszcze nic nie słychać

packet-terminal = TERMINAL

packet-connected = {" "}POŁĄCZONO{" "}

packet-calling = {" "}WOŁAM{" "}

packet-idle = {" "}BEZCZYNNY{" "}

packet-extended-sequence-numbers-window-up = Rozszerzone numery sekwencyjne — okno do 127 ramek.

packet-frames-sent-not-yet-acknowledged = Ramki wysłane i jeszcze niepotwierdzone przez drugą stronę.

packet-retries-against-link-s-limit = Powtórzenia względem limitu tego łącza. Licznik rosnący, gdy niepotwierdzone ramki stoją w miejscu, to obraz zanikającej ścieżki z tej strony.

packet-mail-window-using-link = Okno POCZTA używa łącza.

packet-one-radio-one-channel-one = Jedno radio, jeden kanał, jedno łącze. Sesja Winlink i ten terminal to dwa sposoby jego użycia, a dostaje je ten, kto poprosi pierwszy.

packet-digipeaters-nearest-first-separated-commas = Digipeatery, najbliższy pierwszy, oddzielone przecinkami — OE3XLR-1,OE3XMS-1. Zostaw puste dla stacji, którą słyszysz bezpośrednio, albo żeby użyć domyślnej ścieżki z ustawień packet.

packet-disconnect = {" "}ROZŁĄCZ{" "}

packet-hang-up-properly-wait-far = Rozłącz się porządnie i poczekaj, aż druga strona się zgodzi. Zmiana trybu zamiast tego kończy sesję bez informowania kogokolwiek.

packet-connect = {" "}POŁĄCZ{" "}

packet-mail-window-has-link-finish = Okno POCZTA ma łącze. Najpierw zakończ albo zatrzymaj tamtą sesję.

packet-station-has-no-callsign-yet = Ta stacja nie ma jeszcze znaku — ustaw go w USTAWIENIACH nad panelem monitora. Nic nie jest nadawane, dopóki nie jest ustawiony.

packet-call-station-connected-mode-node = Wołaj tę stację w trybie połączeniowym — węzeł, BBS albo innego operatora.

packet-needs-callsign-call = Potrzebny jest znak do wołania.

packet-clear = {" "}WYCZYŚĆ{" "}

packet-empty-transcript-link-untouched-connected = Opróżnij zapis. Łącze zostaje nietknięte — połączona stacja zostaje połączona.

packet-not-connected-type-callsign-above = Nie połączono. Wpisz znak powyżej i naciśnij POŁĄCZ, żeby wołać węzeł albo BBS.

packet-type-here = pisz tutaj

packet-not-connected = nie połączono

packet-send = {" "}WYŚLIJ{" "}

packet-send-line-node-bbs-reads = Wyślij wiersz. Węzeł albo BBS czyta jeden wiersz naraz.

fsq-speed = Szybkość

fsq-call = Znak

fsq-callsign-directed-fsqcall-messages-defaults = Znak dla wiadomości kierowanych (FSQCALL); domyślnie Twój znak

fsq-tx = ● TX

fsq-contacts = KONTAKTY

fsq-heard = SŁYSZANE

fsq-none = — brak —

fsq-allcall = ALLCALL

fsq-image = OBRAZ

fsq-clear = WYCZYŚĆ

fsq-forget-pictures-received-so-far = Zapomnij dotychczas odebrane obrazki

fsq-send-image = Wyślij obraz…

fsq-right-click-remove = Kliknij prawym, żeby usunąć

fsq-remove-picture = Usuń ten obrazek

fsq-listening = — słucham —

fsq-message = Wiadomość…

fsq-send = {" "}WYŚLIJ{" "}

fsq-call-cq = {" "}WOŁAJ CQ{" "}

fsq-heard-2 = {" "}? słyszane{" "}

fsq-clear-2 = {" "}WYCZYŚĆ{" "}

fsq-fsq-contacts = Kontakty FSQ

fsq-add = Dodaj

publicsdr-tab = + KARTA

publicsdr-open-receiver-new-radio-own = Otwórz ten odbiornik jako nowe radio, w osobnej karcie

publicsdr-point-radio-receiver-replacing-whatever = Skieruj *to* radio na ten odbiornik, zastępując interfejs, na którym jest teraz — z ponownym pytaniem, bo to ustawienia całego radia

publicsdr-not-stated = nie podano

publicsdr-replace = ZASTĄP

publicsdr-point-radio-you-are-receiver = Skieruj radio, na którym jesteś, na ten odbiornik

publicsdr-tab-instead = + KARTA ZAMIAST TEGO

publicsdr-open-receiver-another-radio-leave = Otwórz odbiornik jako kolejne radio i zostaw to w spokoju

publicsdr-cancel = ANULUJ

publicsdr-public-sdrs = PUBLICZNE SDR

publicsdr-available = DOSTĘPNE

publicsdr-hide-receivers-are-full-ones = Ukryj odbiorniki, które są pełne, i te, których operator nie otworzył żadnych kanałów dla aplikacji innych niż przeglądarka

publicsdr-band = W PAŚMIE

publicsdr-only-receivers-cover-current-dial = Tylko odbiorniki, które obejmują bieżącą częstotliwość

publicsdr-low-bw = WĄSKIE

publicsdr-take-spyserver-low-bandwidth-shape = Bierz SpyServer w wersji wąskopasmowej: wąskie okno I/Q, które podąża za częstotliwością, plus własny widok pasma serwera, zamiast megabitów szerokopasmowego I/Q. Bez wpływu na KiwiSDR, który ma tylko jedną wersję.

publicsdr-refresh = ⟳ ODŚWIEŻ

publicsdr-fetch-both-directories-again = Pobierz ponownie oba katalogi

publicsdr-name-place-antenna-band = nazwa, miejsce, antena, pasmo

publicsdr-clear-search = Wyczyść wyszukiwanie

publicsdr-fetching-receiver-lists = Pobieram listy odbiorników…

publicsdr-machine-radio-attached-does-not = Komputer, do którego jest podłączone to radio, nie odpowiada na pytania o urządzenia, więc nie może też pobrać list.

publicsdr-no-match = brak wyników

publicsdr-nothing-matches-try-turning-filter = nic nie pasuje — spróbuj z powrotem włączyć któryś filtr

publicsdr-radio = to radio

publicsdr-radio-s-configuration-has-not = Konfiguracja tego radia jeszcze nie dotarła z komputera, na którym jest, więc nie ma czego kierować na odbiornik — weź go przez + KARTA.

publicsdr-position-not-published-so-nothing = {" "}Jego pozycja nie jest publikowana, więc nic, co usłyszy, nie będzie zgłaszane.

hd-hd-radio = HD Radio

hd-waiting-receiver = czekam na odbiornik…

hd-not-hd-radio-set-mode = Nie w HD Radio. Ustaw tryb na HD Radio na stacji FM z cyfrowymi pasmami bocznymi — częstotliwość idzie na środek nośnej analogowej, a nie obok niej.

hd-no-hd-radio-lock-digital = Brak synchronizacji HD Radio. Cyfrowe pasma boczne są nadawane około 20 dB poniżej nośnej analogowej, więc stacja dobra do słuchania nadal może być za zaszumiona do dekodowania: dekoder potrzebuje kilku sekund na czystej.

hd-sync = SYNCHR.

hd-ofdm-frame-timing-recovered = Odzyskana synchronizacja ramek OFDM

hd-audio = DŹWIĘK

hd-audio-frames-decoding = Ramki dźwięku się dekodują

hd-quality = JAKOŚĆ

hd-lower = DOLNE

hd-upper = GÓRNE

hd-last-minute = ostatnia minuta

hd-waiting-locked-signal = czekam na zsynchronizowany sygnał

hd-mer-l = MER D

hd-modulation-error-ratio-lower-digital = Współczynnik błędu modulacji dolnego cyfrowego pasma bocznego.

hd-mer-u = MER G

hd-modulation-error-ratio-upper-digital = Współczynnik błędu modulacji górnego cyfrowego pasma bocznego.

hd-cber = CBER

hd-channel-bit-error-ratio-after = Bitowa stopa błędów kanału po kodzie wewnętrznym. Poniżej około 1e-3 kod zewnętrzny potrafi ją poprawić; powyżej dźwięk zaczyna się rwać.

hd-offset = PRZESUNIĘCIE

hd-residual-carrier-frequency-offset-large = Pozostałe przesunięcie częstotliwości nośnej. Duże i stałe oznacza, że to wzorzec odbiornika jest odstrojony, a nie emisja.

hd-psmi = PSMI

hd-primary-service-mode-indicator-which = Primary Service Mode Indicator: który z hybrydowych trybów usług FM nadaje stacja.

hd-programme = PROGRAM

hd-restricted-access = {" "}— dostęp ograniczony

spots-pota = POTA

spots-sota = SOTA

spots-freedv = FREEDV

spots-spots = SPOTY

spots-longwave-shortwave-broadcast-stations-air = Długofalowe i krótkofalowe stacje radiofoniczne teraz na antenie

spots-view = W WIDOKU

spots-only-spots-inside-panadapter-span = Tylko spoty w zakresie panadaptera

spots-setup = ⚙ USTAWIENIA

spots-feeds-lookup-upload-settings = Ustawienia strumieni, wyszukiwania i wysyłania

spots-call-station-site-frequency = znak, stacja, miejsce, częstotliwość

spots-clear-search = Wyczyść wyszukiwanie

spots-no-match = brak wyników

spots-no-spots-enable-feed-setup = brak spotów — włącz strumień w ⚙ USTAWIENIA

spots-nothing-matches-search = nic nie pasuje do wyszukiwania

ism-ism-devices = URZĄDZENIA ISM

ism-decoding = DEKODOWANIE

ism-needs-wideband-iq-source-cat = Wymaga szerokopasmowego źródła I/Q; radio CAT wysyła tylko dźwięk

ism-how-far-burst-must-stand = O ile paczka musi wystawać ponad własny poziom szumu kanału, zanim zostanie zdekodowana

ism-give-each-band-width-normally = Daj każdemu pasmu szerokość, jakiej zwykle potrzebuje — ćwierć megaherca dla pasm OOK na 315, 345 i 433 MHz, pełny dla 868 i 915.

ism-several-hundred-more-device-decoders = Kilkaset dodatkowych dekoderów urządzeń z projektu rtl_433, wbudowanych. Czyta urządzenia OOK 433 MHz, do których własne dekodery sdroxide w ogóle nie sięgają. Gdzie oba mogą odczytać urządzenie, rtl_433 zna o wiele więcej wariantów i przejmuje.

ism-t-1-your-own = 1 Twój własny

ism-device-decoders-registered-how-many = Zarejestrowane dekodery urządzeń, ile pochodzi z Twojego rtl433_flex.conf i ile transmisji zdekodowano od startu.

ism-reload-decoders = WCZYTAJ DEKODERY

ism-re-read-rtl433-flex-conf = Wczytaj ponownie rtl433_flex.conf po jego edycji. Już usłyszane urządzenia zostają na liście.

ism-rtl-433-knows-more-variants = rtl_433 zna więcej wariantów tych urządzeń niż własne dekodery sdroxide, więc to on je czyta, gdy tu słucha. Wybierz inne pasmo, a znów przejmą własne dekodery sdroxide.

ism-decoder-your-rtl433-flex-conf = Dekoder w Twoim rtl433_flex.conf został odrzucony. Pozostałe się wczytały. Popraw wiersz i naciśnij WCZYTAJ DEKODERY.

ism-waiting-decoder = czekam na dekoder…

ism-where-decoder-actually-listening-follows = Gdzie dekoder naprawdę słucha. To podąża za sprzętowym środkiem odbiornika, a nie za VFO — przy szerokim odbiorniku SDR mogą być daleko od siebie, a to okno decyduje, które kanały są osiągalne.

ism-transmissions-gate-opened-how-many = Transmisje, na których otworzyła się bramka, i ile dało poprawną ramkę. Dużo paczek i brak dekodowań oznacza, że pasmo jest zajęte urządzeniami, których sdroxide jeszcze nie umie czytać. Zero oznacza, że nic nie dochodzi do progu — obniż go albo sprawdź, czy częstotliwość jest w paśmie.

ism-nothing-heard-yet = jeszcze nic nie słychać

ism-click-tune-receiver =


    Kliknij, żeby dostroić do niego odbiornik

app-hpsdr = HPSDR

app-rtl-sdr = RTL-SDR

app-rtl-sdr-rtl-tcp = RTL-SDR (rtl_tcp)

app-spyserver-vfo = SpyServer (VFO)

app-airspy-hf = Airspy HF+

app-sdrplay = SDRplay

app-elad = ELAD

app-airspy = Airspy

app-sxceiver = SXceiver

app-usrp = USRP

navtex-messages = WIADOMOŚCI

navtex-sync = SYNCHR.

navtex-character-phase-locked-signal-being = Faza znaków jest zsynchronizowana — sygnał jest czytany.

navtex-characters-whose-first-copy-was = Znaki, których pierwsza kopia była uszkodzona i zostały wzięte z powtórzenia pięć pozycji później, oraz te, w których obie były złe. Znak NAVTEX jest wysyłany dwa razy; to cała jego korekcja błędów.

navtex-swap-mark-space-tones-signal = Zamień tony mark i space, dla sygnału odbieranego na drugiej wstędze. Wył. to górna wstęga na częstotliwości kanału, czyli to, co mówi każda opublikowana instrukcja strojenia tej służby.

navtex-starting-navtex-receiver = uruchamiam odbiornik NAVTEX…

navtex-nothing-yet-station-transmits-ten = jeszcze nic — stacje nadają w zaplanowanych szczelinach, a niektóre wtedy, gdy mają ostrzeżenie

navtex-cut-short = urwana

navtex-message = WIADOMOŚĆ

navtex-time-day-stated-message-utc = Godzina podana w wiadomości (UTC): tylko do wyświetlenia

navtex-receiving = ODBIÓR

navtex-monitor = MONITOR

navtex-everything-decoded-message-not = wszystko zdekodowane, wiadomość czy nie

rfpaint-rf-paint = MALOWANIE W.CZ.

rfpaint-scan-speed = Szybkość skanowania

rfpaint-how-fast-text-image-scanned = Jak szybko tekst/obraz jest wpisywany na wodospad. Niżej to wolniej i czytelniej; 100% = szybkość podstawowa, 25% (środek) to ustawienie domyślne.

rfpaint-abort = Przerwij

rfpaint-text-paint = MALOWANIE TEKSTU

rfpaint-type-text-paint = Wpisz tekst do namalowania…

rfpaint-preview-waterfall = PODGLĄD WODOSPADU

rfpaint-type-text-preview = wpisz tekst do podglądu

rfpaint-transmit = {"  "}NADAJ{"  "}

rfpaint-image-paint = MALOWANIE OBRAZU

rfpaint-no-image-loaded = nie wczytano obrazu

rfpaint-load-image = Wczytaj obraz…

rfpaint-load-image-preview = wczytaj obraz do podglądu

hfdl-listen = SŁUCHAJ

hfdl-switches-engine-s-hfdl-downconverter = Włącza albo wyłącza konwerter w dół i dekoder HFDL silnika. Dekodowanie kosztuje tor 24 kHz i wątek roboczy niezależnie od tego, czy okno jest otwarte.

hfdl-channel-assigned-frequency-listen-anything = Kanał (przydzielona częstotliwość), na którym słuchać. Działa wszystko w paśmie — stacje HFDL nadają od 2,8 do 22 MHz — na stałym torze 24 kHz ze środkiem tutaj.

hfdl-save-hfdl-decode-log-file = Zapisz log dekodowań HFDL do pliku

hfdl-riverhead-northern-atlantic-north-america = Riverhead (północny Atlantyk/Ameryka Północna) — domyślny i kanał, na którym dekoder był sprawdzany.

hfdl-hfdl-assigned-frequency = Przydzielona częstotliwość HFDL.

hfdl-one-your-saved-channels-click = Jeden z Twoich zapisanych kanałów — kliknij, żeby dostroić, kliknij prawym, żeby usunąć.

hfdl-hfdl-selected-but-decoding-off = HFDL jest wybrany, ale dekodowanie jest wyłączone — naciśnij SŁUCHAJ powyżej

hfdl-decodes = DEKODOWANIA

hfdl-nothing-decoded-yet-ground-station = Jeszcze nic nie zdekodowano — sygnał stacji naziemnej powtarza się co ~32 s, gdy jakaś jest na kanale.

hfdl-no-decode-matches-filter = Żadne dekodowanie nie pasuje do filtra.

hfdl-decoding = DEKODOWANIE

hfdl-decoding-off = DEKODOWANIE WYŁ.

hfdl-dbfs = — dBFS

rade-rade = RADE

rade-freedv-v1-digital-voice = Głos cyfrowy FreeDV V1

rade-tx = ● TX

rade-mute-analog = WYCISZ ANALOG

rade-mute-demodulated-audio-so-only = Wycisz zdemodulowany dźwięk, żeby słychać było tylko zdekodowaną mowę. W przeciwnym razie surowy sygnał jest przepuszczany zawsze, gdy modem nie ma nic do odtworzenia — ten szum to sposób na znalezienie relacji, zanim się zsynchronizuje, więc zostaw to wyłączone podczas strojenia.

rade-sync = SYNCHR.

rade-how-far-received-signal-sits = Jak daleko odebrany sygnał jest od miejsca, w którym spodziewa się go modem. Duże wartości nadal się dekodują — pętla akwizycji je śledzi — ale dosunięcie częstotliwości tak, żeby było blisko zera, daje największy zapas.

rade-snr = SNR —

rade-callsign-station-put-end-over =
    Znak, który stacja umieściła w ramce końca relacji — jedynym miejscu relacji RADE, w którym jest wysyłany. To również jest zgłaszane do FreeDV Reporter, więc stacja, którą słyszysz, pojawia się na qso.freedv.org jako usłyszana przez Ciebie.

    Trzymany przez minutę po zniknięciu sygnału i usuwany, gdy zaczniesz własną relację: wskazuje stację na częstotliwości, a nie każdą stację, jaką odbiornik kiedykolwiek słyszał.

rade-stop-talking = PRZESTAŃ MÓWIĆ

rade-talk-ptt = MÓW (PTT)

rade-open-close-rade-over-modem = Otwórz albo zamknij relację RADE. Modem potrzebuje ~120 ms mowy, zanim wyjdzie pierwsza ramka, i wysyła ramkę końca relacji, gdy przestaniesz, więc nadawanie trwa chwilę dłużej niż przycisk.

rade-rade-v1-occupies-roughly-1060 = RADE V1 zajmuje mniej więcej 1060–1880 Hz pasma przepustowego — górna wstęga, albo dolna na 160, 80 i 40 m, gdzie RADE trzyma się zwyczaju fonii, a sdroxide przełącza za Ciebie. Umieść sygnał w zacienionym paśmie na wodospadzie; modem znajdzie go stamtąd.

net-fail = BŁĄD

net-downloading = Pobieram…

net-adif-import-failed-file-could = Import ADIF nie powiódł się: nie udało się przetworzyć pliku

net-channel-import-failed-file-could = Import kanałów nie powiódł się: nie udało się odczytać pliku

net-channel-import-nothing-read-chirp = Import kanałów: nic do odczytu — plik CHIRP CSV zaczyna się od wiersza nagłówka z nazwami kolumn, z których jedna musi być Frequency

pi4-receptions = ODBIORY

pi4-save-pi4-reception-list-csv = Zapisz listę odbiorów PI4 jako CSV

pi4-next-generation-beacon = Radiolatarnia nowej generacji

pi4-time-left-one-minute-beacon = Czas pozostały w tym minutowym cyklu radiolatarni. Wiadomość PI4 jest szukana, gdy okno zdąży się wypełnić poza miejsce, w którym by się kończyła.

pi4-decoding = dekoduję…

pi4-band = Pasmo

pi4-last-cycle = Ostatni cykl

pi4-nothing-heard = nic nie słychać

pi4-receive-only-tune-so-beacon = Tylko odbiór. Dostrój tak, żeby identyfikacja CW radiolatarni była na 800 Hz dźwięku — własny zwyczaj sieci — a cztery tony PI4 wypadną tam, gdzie ten dekoder domyślnie ich szuka.

awards-awards = DYPLOMY

awards-band = Pasmo

awards-all = Wszystkie

awards-dxcc = DXCC

awards-grids = Lokatory

awards-worked-all-states = Worked All States

awards-cq-zones-waz = Strefy CQ (WAZ)

awards-dxcc-entities = Kraje DXCC

acars-acars = ACARS

acars-audio-decoder-s-passband = Dźwięk w paśmie przepustowym dekodera.

acars-blocks-framed-blocks-whose-check = Bloki, które dały się wyodrębnić, i bloki, których suma kontrolna się nie zgodziła.

acars-starting-acars-receiver = uruchamiam odbiornik ACARS…

acars-channel = KANAŁ

acars-tune-dial-here = Dostrój tutaj częstotliwość.

acars-channel-out-of-range = Poza zakresem odbioru tego radia.

acars-nothing-yet-acars-quiet-between = Jeszcze nic. ACARS milczy między samolotami — zostaw go na kanale i czekaj na paczkę.

acars-check-failed = kontrola nieudana

acars-block-check-sequence-did-not = Suma kontrolna bloku się nie zgodziła — tekst może być błędny.

acars-no-text = (brak tekstu)

login-sdr-oxide = SDR OXIDE

login-username = Nazwa użytkownika

login-password = Hasło

login-remember-device = Zapamiętaj na tym urządzeniu

login-signs-without-asking-next-time = Następnym razem loguje bez pytania i wpuszcza kartę widoku 3D w ogóle bez pytania. Hasło jest przechowywane jawnym tekstem, więc zostaw to wyłączone na komputerze, z którego korzystają inni.

login-keeps-password-device-clear = Przechowuje hasło na tym urządzeniu jawnym tekstem.

login-checking = {" "}SPRAWDZAM…{" "}

login-sign = {" "}ZALOGUJ{" "}

login-wrong-password-shuts-server-s = Złe hasło zamyka drzwi serwera na kilka sekund, więc to może chwilę potrwać.

help-find = SZUKAJ

help-find-manual = szukaj w instrukcji

help-previous-match-shift-enter-shift = Poprzednie trafienie (Shift+Enter, Shift+F3)

help-next-match-enter-f3 = Następne trafienie (Enter, F3)

help-no-matches = brak trafień

help-clear-search-esc = Wyczyść wyszukiwanie (Esc)

help-sdroxide-manual = INSTRUKCJA SDROXIDE

help-contents = SPIS TREŚCI

aismap-t-1-station-heard-waiting-report = słychać 1 stację — czekam, aż zgłosi pozycję

aismap-double-click-reframe = kliknij dwukrotnie, żeby wykadrować

aismap-zoom-out-wheel-pinch-do = Pomniejsz — kółko albo uszczypnięcie też to robią

aismap-zoom-about-middle-chart = Powiększ względem środka mapy

aismap-frame-everything-being-tracked-again = Wykadruj ponownie wszystko, co jest śledzone — dwukrotne kliknięcie też to robi

macros-nocall = BRAK ZNAKU

macros-remove-button = Usuń ten przycisk

gridtracker-grid-tracker = MAPA LOKATORÓW

gridtracker-drag-pan-wheel-zoom-amber = Przeciągnij, żeby przesunąć, kółko, żeby powiększyć. Bursztynowy = zrobiony, zielony = potwierdzony, błękitny = słyszany.

remote-server-busy-another-client-connected = serwer zajęty — połączony jest inny klient

remote-transmitting-but-client-s-microphone = Nadawanie trwa, ale mikrofon tego klienta w ogóle nie daje dźwięku — nic nie jest modulowane. W przeglądarce sprawdź, czy strona dostała zgodę na mikrofon i czy żadna inna aplikacja go nie trzyma.

remote-connection-closed = połączenie zamknięte

solarbtn-solar-system-3d-view-sun = Widok 3D Układu Słonecznego — Słońce, Ziemia, Księżyc, plamy i CME (osobne okno)

solarbtn-solar-system-3d-view-sun-2 = Widok 3D Układu Słonecznego — Słońce, Ziemia, Księżyc, plamy i CME (nowa karta przeglądarki)

speech-loading-voice = Wczytuję głos…

speech-browser-client-cannot-speak-yet = klient w przeglądarce jeszcze nie umie mówić

freqdisplay-double-click-type-frequency = Kliknij dwukrotnie, żeby wpisać częstotliwość

freqdisplay-tap-type-frequency = Dotknij, żeby wpisać częstotliwość

solarstate-home = START

solarstate-dwarf-planets = PLANETY KARŁOWATE

adsbmap-double-click-reframe = kliknij dwukrotnie, żeby wykadrować

aprsmap-double-click-reframe = kliknij dwukrotnie, żeby wykadrować

solarnet-connection-closed = połączenie zamknięte

alerts-could-not-start-alert-thread = nie udało się uruchomić wątku alarmów

hfdlmap-no-aircraft-located-yet = jeszcze nie zlokalizowano samolotów

worldmap-double-click-reframe = KLIKNIJ DWUKROTNIE, ŻEBY WYKADROWAĆ

duopower-sets-fdm-duo-s-own = Ustawia własne ustawienie mocy FDM-DUO (menu 34 TX POWER). Wysterowanie i Tune ustawiają wtedy moc w jego obrębie, a SDRoxide wysyła to ustawienie ponownie przy każdym połączeniu.

download-browser-could-not-read-file = przeglądarka nie mogła odczytać tego pliku

morse-translate = TŁUMACZ

morse-practice = ĆWICZ

morse-learn = UCZ SIĘ

morse-morse = MORSE

morse-text-morse = Tekst → Morse

morse-morse-text = Morse → Tekst

morse-per-character-space-between-characters = `.` i `-` na znak, spacja między znakami, ` / ` między słowami. Alfabet ITU, cyfry, interpunkcja i popularne skróty proceduralne.

morse-reference-translator-available-desktop-build = Tłumacz wzorcowy jest dostępny w wersji na komputer.

morse-play-what-you-type-your = Odtwarzaj to, co piszesz, na własnych głośnikach

morse-play = ODTWÓRZ

morse-stop = STOP

morse-every-character-learned-well-done = Wszystkie znaki opanowane — brawo.

morse-reveal = POKAŻ

morse-reset = RESETUJ

morse-replay = POWTÓRZ

morse-what-did-you-hear = Co usłyszałeś?

morse-check = SPRAWDŹ

morse-press-new-hear-character = Naciśnij NOWY, żeby usłyszeć znak.

morse-tone = Ton

morse-speed = Szybkość

morse-spacing = Odstępy

morse-characters-go-out-speed-above = Znaki idą z szybkością powyżej; to jest szybkość, z jaką wysyłane są *przerwy*, więc początkujący słyszy literę w całości, zanim sam umie ją tak szybko nadać.

morse-playback-available-desktop-build = Odtwarzanie jest dostępne w wersji na komputer.

adsb-row-altitude = wysokość

adsb-row-track = kurs

adsb-row-turning = skręt

adsb-row-squawk = squawk

adsb-row-range = odległość

adsb-row-position = pozycja

adsb-row-signal = sygnał

adsb-row-frames = ramki

rade-transmitting = nadawanie

decodes-odd = NIEP.

decodes-new = NOWY

js8-new = NOWY

ais-row-status = stan

ais-row-speed = prędkość

ais-row-course = kurs

ais-row-heading = kierunek dziobu

ais-row-turning = skręt

ais-row-altitude = wysokość

ais-row-size = wymiary

ais-row-draught = zanurzenie

ais-row-destination = cel podróży

ais-row-range = odległość

ais-row-signal = sygnał

ais-row-type = typ

ais-row-position = pozycja

ais-row-messages = wiadomości

ism-off = WYŁ.

textmodem-frequency-shifted = z przesuwem częstotliwości

winlink-to-heading = DO

aismap-heard-no-position-newer-than = słychać: { $heard } — brak pozycji nowszej niż { $drop_map_s } s

aismap-stations-heard-waiting-position-report = słychać stacji: { $heard } — czekam na raport pozycji

aismap-km-across = { $lon_span }° · ~{ $km } km szerokości

alerts-alarming = alarm na { $device }

alerts-alarm-device-unavailable = urządzenie alarmu niedostępne: { $error }

awards-worked = zrobione: { $w }

awards-confirmed = potwierdzone: { $value }

drm-not-decoding = { $channel } się nie dekoduje

drm-symbols = symbole: { $value } · { $frame }

drm-not-decodable = { $value } — nie do zdekodowania

drm-broadcaster-s-clock-utc = zegar nadawcy { $year }-{ $month }-{ $day } { $hour }:{ $minute } UTC

duopower-max-fdm-duo-s-full =
    MAX: pełna moc FDM-DUO, około 8 W. Ustawienie do użycia z HR500 w torze.

    { $base }

duopower-t-5-w-hr500-line-will =
    5 W. Z HR500 w torze przy tym ustawieniu na większości pasm nie osiągnie pełnej mocy: użyj MAX i zmniejszaj Wysterowaniem.

    { $base }

duopower-w-running-barefoot-qrp =
    { $code } W, do pracy bez wzmacniacza albo QRP.

    { $base }

gridtracker-worked = zrobione: { $worked }

gridtracker-confirmed = potwierdzone: { $confirmed }

gridtracker-heard = słyszane: { $heard }

hd-decode = Dekoduj { $value } ({ $codec_label })

hfdl-khz-already-has-chip = { $cur_khz } kHz ma już przycisk

hfdl-save-current-channel-khz-one = Zapisz bieżący kanał ({ $cur_khz } kHz) jako jeden z własnych przycisków

hfdl-aircraft = samoloty: { $aircraft }

hfdl-bursts = paczki: { $bursts }

hfdl-decodes-2 = dekodowania: { $decodes }

hfdl-fixed = poprawione: { $fec }

ism-not-decoded-yet = { $hint } — jeszcze nie zdekodowano

ism-listen-tunes-radio-there-one = Słuchaj na { $value } — stroi tam radio. Jedno pasmo naraz: są za daleko od siebie, żeby jakikolwiek odbiornik objął dwa jednocześnie.

ism-watch-hz-around-band-centre = Obserwuj { $value }Hz wokół środka pasma, niezależnie od tego, o co prosiłoby pasmo. Węziej pasuje do odbiornika, który nie daje własnej szerokości pasma; szerzej sięga urządzeń dalej od środka. Twój odbiornik musi oddać około jednej trzeciej więcej niż to.

ism-rtl-433 = rtl_433 — { $why }

ism-rtl-433-khz = rtl_433 { $value } · { $khz } kHz

ism-your-own = Twoich własnych: { $flex }

ism-decoders-decoded = dekodery: { $decoders } ({ $flex }), zdekodowano: { $decodes }

ism-handled-rtl-433 = obsługiwane przez rtl_433: { $names }

ism-flex = flex: { $error }

ism-window-mhz-mhz-wide = okno { $mhz } MHz, szerokość { $e62 } MHz

ism-bursts-decoded = paczki: { $bursts }, zdekodowano: { $decodes }

ism-devices = urządzenia: { $ism_reports }

ism-id-mhz-db-heard-first =
    { $protocol } id { $device }
    { $e6 } MHz { $snr_db } dB odebrano { $value }×
    pierwszy odbiór { $first_at } temu

logbook-confirmations-downloaded-newly-confirmed = Potwierdzenia: pobrano { $recs }, nowo potwierdzonych { $matched }

logbook-qso = { $qso_log } QSO

logbook-worked-before = ⚠ JUŻ ZROBIONY ({ $dupe_band })

logbook-utc-qso = { $oldest }–{ $newest } UTC · { $value } QSO

app-radio = radio { $id }

morse-could-not-start-morse-audio = nie udało się uruchomić wątku dźwięku Morse’a: { $error }

morse-no-audio-output = brak wyjścia dźwięku: { $error }

morse-about-s = około { $farnsworth_wpm } s

morse-characters-play = Znaki w grze: { $set }

morse-score-run = Wynik: { $correct } / { $total }. Seria: { $streak } z { $value }.

morse-correct = dobrze — { $value }

morse-was = to było { $value }

net-adif-import-failed = Import ADIF nie powiódł się: { $error }

net-not-unicode-read = {" "}(nie Unicode; odczytano jako { $enc })

net-received-reports-swl-left-out = , pominięto raporty odbioru (SWL): { $n }

net-adif-import-added-duplicates-skipped = Import ADIF: dodano { $added }, pominięto duplikatów { $skipped }{ $reports }{ $assumed }

net-channel-import-failed = Import kanałów nie powiódł się: { $error }

net-line-s-skipped = , pominięte wiersze: { $n }

net-not-unicode-read-2 = {" "}(nie Unicode; odczytano jako { $enc })

net-channel-import-channel-s-read = Import kanałów: odczytane kanały: { $n }{ $skipped }{ $assumed }

acars-frames-bad = ramki: { $frames } · złe: { $bad }

acars-mode = tryb { $mode }

adsb-aircraft-3 = samoloty: { $aircraft }

adsb-frames = ramki: { $frames }

adsb-preambles = preambuły: { $preambles }

adsb-bad-crc = złe CRC: { $bad_crc }

adsb-tune = DOSTRÓJ { $mhz }

adsb-ft-barometric = { $ft } ft barometryczna

ais-vessels-3 = statki: { $vessels }

ais-messages = wiadomości: { $messages }

ais-slots = szczeliny: { $bursts }

ais-bad-fcs = złe FCS: { $bad_fcs }

ais-ais-mhz = AIS { $value } ({ $mhz } MHz) — { $value2 }

ais-ais-mhz-slots-messages-floor = AIS { $value } ({ $mhz } MHz) — szczeliny: { $bursts }, wiadomości: { $messages }, poziom szumu { $floor_dbfs } dBFS

ais-ais = AIS { $value }

ais-tune = DOSTRÓJ { $mhz }

ais-ships-heard-are-khz-off = słyszane statki są { $khz } kHz obok częstotliwości ({ $mhz } ppm przy 162 MHz) — ustaw korekcję częstotliwości odbiornika SDR, bo transmisje powyżej około 5 kHz przestaną się dekodować

ais-over-ground = { $value }° względem dna

ais-dbfs-db-snr = { $rssi_dbfs } dBFS, SNR { $snr_db } dB

ais-last-type-ais = { $messages } (ostatni typ { $last_type }, AIS { $channel })

ais-ais-2 = AIS { $ch }

ais-mhz-marine-channel-ship-alternates = { $mhz } MHz — kanał morski { $ch }. Statek nadaje na zmianę na obu, więc wyłączenie jednego o połowę zmniejsza, jak często słychać każdy statek.

aprs-object = obiekt od { $reported_by }

aprs-via = przez { $via }

aprs-object-reported = obiekt zgłoszony przez { $reported_by }

aprs-digit-s-blanked = ± wygaszone cyfry: { $ambiguity }

aprs-wind-m-s = wiatr { $value }° { $value2 } m/s

aprs-gust = porywy { $value }

aprs-rain-mm-h = deszcz { $value } mm/h

aprs-frame-s-last-ago = ramki: { $packets }, ostatnia { $last_heard } temu

aprs-via-2 = przez { $via }

aprs-bad = złe: { $bad_frames }

aprs-other = inne: { $non_aprs }

aprs-sent = wysłano ×{ $tries }

aprs-stn = stacje: { $stations }

aprs-queued = w kolejce: { $tx_queue }

atchat-master = główna { $value }

atchat-last-heard-s-ago-click = { $status } — ostatnio słyszana { $age_s } s temu · kliknij, żeby otworzyć kartę wiadomości bezpośrednich

atchat-close-tab = zamknij kartę { $peer }

atchat-direct-message = wiadomość bezpośrednia do { $value }

atchat-cannot-display = nie można wyświetlić { $path }

cw-click-decoder-neural-one-copies =
    { $hint }

    Kliknij, żeby przełączyć na dekoder { $neural }. Neuronowy odbiera słabsze sygnały i czyta ręcznie nadawane CW, którego nie przyjmie dopasowanie czasowe; czasowy jako jedyny odbiera litery akcentowane — Ä, Ö, Å, Ü, É — bo model nie ma dla nich klasy wyjściowej.

cw-idle-s = BEZCZ. { $idle } s

decodes-save-decodes-list-adif-received = Zapisz dekodowania z listy ({ $n }) jako ADIF — raporty odbioru, nie łączności. Dekodowania bez nadawcy są pomijane.

decodes-save-decodes-list-csv-one = Zapisz dekodowania z listy ({ $n }) jako CSV, jeden wiersz na każde

decodes-session-qso = Sesja: { $session } QSO

decodes-save-whole-logbook-qso-adif = Zapisz cały dziennik ({ $logged } QSO) jako ADIF

decodes-save-whole-logbook-qso-text = Zapisz cały dziennik ({ $logged } QSO) jako tekst

decodes-hz-slots = { $audio_hz } Hz · szczeliny { $odd }

decodes-your-slot-timing-against-stations =
    Twoja synchronizacja szczelin względem słyszanych stacji.
    { $after }

    Obejmuje cały tor odbioru, więc wolny tor dźwięku albo sieci liczy się tak samo jak zły zegar. Poniżej 0,5 s jest wygodnie.

decodes-pile-up = PILE-UP { $fox_queue }

decodes-queue = KOLEJKA { $call_queue }

decodes-db-hz-click-remove =
    { $waiting } · { $snr_db } dB · { $audio_hz } Hz{ $unwrap_or_default }
    Kliknij, żeby usunąć

js8-every-speed-being-decoded-marks = Dekodowane są wszystkie szybkości; ▸ oznacza { $speed }, tę, którą nadajesz

js8-every-speed-being-decoded-click = Dekodowane są wszystkie szybkości. Kliknij, żeby zamiast tego nadawać w { $speed }

js8-transmit-decode = Nadawaj i dekoduj w { $speed }

js8-beaconing-every-min-click-stop = Beacon co { $hb_min } min — kliknij, żeby zatrzymać

js8-last-beacon-went-out-hz = Ostatni beacon wyszedł na { $hz } Hz — wolne miejsce w podpaśmie heartbeat { $value }–{ $value2 } Hz, wybrane tak, żeby wypadło z dala od dekodowanych sygnałów.

js8-frames-s = ramki { $tx_frames_pending }/{ $tx_frames_total } · { $left } s

js8-decoded = Zdekodowano w { $speed }

js8-frames = … (ramki: { $frames })

js8-reply-2 = Odpowiedz { $value }: „{ $value2 }”

js8-address-composer = Zaadresuj edytor do { $value }

macros-f-sends = F{ $i }: wysyła „{ $text }”

macros-sends = Wysyła „{ $text }”

macros-most = { $value } to maksimum

navtex-characters-lost = utracone znaki: { $lost }

packet-bad = złe: { $bad_frames }

packet-link-layer = Warstwa łącza jest w stanie { $link }

packet-via = {" "}przez { $via }

packet-unacked = niepotwierdzone: { $unacked }

packet-retry = powtórzenie { $retries }

pi4-beacon = { $last_slot_spots } { $last_slot_spots ->
        [one] radiolatarnia
        [few] radiolatarnie
       *[other] radiolatarni
    }

pi4-utc-ago = { $t }:{ $t2 } UTC — { $slot_utc } temu

rade-snr-db = SNR { $snr_db } dB

rade-offset-hz = przesunięcie { $freq_offset_hz } Hz

rade-heard = słyszany { $call }

rade-samples-dropped-between-receiver-decoder = ⚠ { $dropped } próbek zgubionych między odbiornikiem a dekoderem — ten komputer nie nadąża z dekodowaniem neuronowym.

textmodem-char-s = { $chars_per_sec } zn./s

textmodem-char-s-hz-wide = { $value } — { $chars_per_sec } zn./s, szerokość { $bandwidth_hz } Hz, { $keyed }

vdl2-frames = ramki: { $frames }

vdl2-bursts = paczki: { $bursts }

vdl2-sync = synchr.: { $syncs }

vdl2-hdlc-bad = złe HDLC: { $hdlc_bad }

vdl2-bad-fcs = złe FCS: { $fcs_bad }

vdl2-mhz-bursts-frames-noise-floor = { $mhz } MHz, { $what } — paczki: { $bursts }, ramki: { $frames }, poziom szumu { $floor_dbfs } dBFS

vdl2-tune = DOSTRÓJ { $mhz }

vdl2-held-2 = ZATRZYMANY +{ $since }

vdl2-use-worldwide-where-every-link = { $what } — używany na całym świecie i tam zaczyna się każde łącze. Ten zostaw, jeśli zostawiasz tylko jeden.

vdl2-assigned-which-channels-carry-anything = Przydzielony do { $what }. To, które kanały cokolwiek niosą, zależy od tego, gdzie jesteś: zostaw wszystkie włączone, chyba że wiesz inaczej.

vdl2-mhz-db-snr-dbfs-evm = { $mhz } MHz · SNR { $snr_db } dB · { $rssi_dbfs } dBFS · EVM { $evm_deg }° · { $freq_err_hz } Hz · poprawione symbole RS: { $rs_corrected }

vdl2-characters = znaki: { $parity_errors }

vdl2-parameter-sdroxide-does-not-read = { $unknown } { $unknown ->
        [one] parametr, którego
        [few] parametry, których
       *[other] parametrów, których
    } SDRoxide nie czyta — pokazane wyżej jako identyfikator i bajty

wefax-lines-held = trzymane linie: { $live_size }

wefax-pixels-per-line = { $width } pikseli na linię

wefax-shift-picture-pixels = Przesuń obraz o { $px } pikseli

wefax-charts-are-saved-click-copy =
    Mapy są zapisywane { $place }

    Kliknij, żeby skopiować ścieżkę

wefax-finished-charts-are-saved-collect = Gotowe mapy są zapisywane { $place } i zbierają się tutaj.

wefax-pixels-right-click-delete =
    { $when_full }
    { $size } × { $size2 } pikseli
    { $value }

    Kliknij prawym, żeby usunąć

wefax-older-store = starszych w magazynie: { $older }

wefax-older-load-more = starszych: { $older } — wczytaj więcej

wefax-published-carrier-khz-dial-khz = Publikowana nośna { $f } kHz → częstotliwość { $value } kHz USB

wefax-delete-chart-2 = Usuń tę mapę { $dir }

wspr-rx-heard-us = odebrane: { $heard_us } · słyszało nas: { $heard_us2 }

wspr-beacon = { $last_slot_spots } { $last_slot_spots ->
        [one] radiolatarnia
        [few] radiolatarnie
       *[other] radiolatarni
    }

wspr-beaconing-duty = nadawanie beacona — { $wspr_power_dbm }, { $wspr_tx_percent }% czasu

wspr-listening-duty = nasłuch ({ $wspr_tx_percent }% czasu nadawania)

wspr-beacon-one-two-minute-slot = Beacon w jednej dwuminutowej szczelinie na każde { $pct } — { $pct2 }% z nich, równo rozłożonych — z mocą { $wspr_power_dbm }. Szczelina, od której zaczyna się cykl, jest losowana z Twojego znaku, więc dwie stacje z tym programem nie zaczynają razem.

wspr-transmitting-set-general-tab-settings = Nadaję jako { $call } w { $sent } — ustawione na karcie Ogólne w Ustawieniach.

wspr-utc-ago = { $t }:{ $t2 } UTC — { $slot_utc } temu

publicsdr-antenna =
    { $address }
    { $device }
    antena: { $antenna }
    { $e3 }

publicsdr-receivers-fetched-ago = odbiorniki: { $entries } · { $per_net } · pobrano { $age } temu

publicsdr-showing-search-narrow = pokazuję { $shown } z { $n } — wyszukaj, żeby zawęzić

publicsdr-match = pasujących: { $n }

publicsdr-replace-taking-receiver-points-same =
    Zastąpić { $this } przez { $entry }?

    { $this2 } jest na { $iface }. Wzięcie tego odbiornika kieruje tę samą kartę na { $address }, zmienia jej nazwę na „{ $entry2 }” i trzyma częstotliwość w { $range_label }, który publikuje odbiornik — nic tutaj nie nadaje.

    Ustawienia { $iface2 } zostają, gdzie są, tak samo jak zakresy dla nich podane: przełączenie interfejsu z powrotem w Ustawienia → Radio przywraca radio takie, jakie było.

publicsdr-receptions-will-reported = {" "}Odbiory będą zgłaszane z { $value }.

publicsdr-pointing-radio = Kieruję to radio na { $entry }…{ $site }

publicsdr-opening-another-radio = Otwieram { $entry } jako kolejne radio…

qo100-khz-3 = +{ $park_lo_hz } … +{ $park_hi_hz } kHz

qo100-before-switching-tune-so-beacon = Przed włączeniem: dostrój tak, żeby dwa listki beacona były między +{ $park_lo_hz } a +{ $park_hi_hz } kHz na pasku (zacieniony tor).

qo100-receiver-currently-listening-around-mhz = Odbiornik słucha teraz w okolicy { $mhz } MHz — daleko od beacona 10489,750 MHz, więc nie ma tu czego rysować. Dekoder i tak szuka dalej.

qo100-receiver-currently-covers-only-khz = odbiornik obejmuje tu teraz tylko ±{ $khz } kHz — reszta paska zostaje pusta

qo100-null-db-sym-snr-db = dołek { $est_null_depth_db } dB sym. { $est_symmetry } snr { $est_snr_db } dB

qo100-hz-s-hz-s-de = { $est_drift_hz_s } Hz/s { $est_drift_accel_hz_s2 } Hz/s² (kompensowane przed dekodowaniem)

qo100-hz-s-de-rotated-before = { $est_drift_hz_s } Hz/s (kompensowane przed dekodowaniem)

qo100-found-empty = znalezione: { $est_updates }, puste: { $est_misses }

qo100-last-s-ago = {"   "}ostatnio { $auto_last_hz } ({ $auto_last_unix } s temu)

qo100-over-correction = { $auto_total_hz } w { $auto_applies } { $auto_applies ->
        [one] korekcie
       *[other] korektach
    }{ $last }

qo100-sync-32-err = synchr. { $sync_bit_errors } / 32 bł. ×{ $sync_matches }

qo100-frame-buffer = bufor ramki { $frame_fill }%

qo100-blocks-tried-decoded = sprawdzone bloki: { $blocks_tried }, zdekodowane: { $blocks_locked }

qo100-last-applied-s-ago-hz = ostatnio zastosowano { $ago } s temu: { $old } → { $new } Hz ({ $old2 } Hz)

qo100-locked-block-tried-locked = zsynchronizowany — sprawdzono { $blocks_tried } { $blocks_tried ->
        [one] blok
        [few] bloki
       *[other] bloków
    }, zsynchronizowano { $blocks_locked }

qo100-searching-block-tried-none-locked = szukam — sprawdzono { $blocks_tried } { $blocks_tried ->
        [one] blok
        [few] bloki
       *[other] bloków
    }, jeszcze bez synchronizacji

rds-auto = Auto ({ $standard })

rds-type = typ { $class }

rds-groups = · grupy: { $groups }

rds-blocks-error = · { $ber } % bloków z błędem

rds-clean-corrected-lost = czyste: { $blocks_ok } · poprawione: { $blocks_corrected } · utracone: { $blocks_bad }

speech-voice-2 = Głos: { $voice }

speech-speech-unavailable = Mowa niedostępna: { $error }

spots-transmissions = transmisje: { $stations }

winlink-last-session-failed = ostatnia sesja nieudana — { $err }

winlink-last-session-received-sent = ostatnia sesja: odebrano { $last_received }, wysłano { $last_sent }

winlink-empty = { $to_lowercase } jest pusta

winlink-showing = pokazuję { $entries } z { $total }

winlink-fetching = pobieram { $mid }…

winlink-from-2 = od { $msg } { $date }

winlink-attachment-bytes = załącznik: { $att } ({ $data } bajtów)

aprsmap-object =
    {""}
    obiekt od { $reported_by }

aprsmap-heard-ago =
    {""}
    słyszany { $age } temu

download-reading = odczyt { $path }: { $error }

help-missing-image = {"["}brak obrazu: { $path }]

hfdlmap-mhz =
    {""}
    { $e3 } MHz

hfdlmap-fix =
    {""}
    { $fixes } fix{ $es }

hfdlmap-heard-ago =
    {""}
    słyszany { $last_at } temu

remote-protocol-error = błąd protokołu: { $error }

solarnet-bad-message = zła wiadomość: { $error }

solarnet-solar-protocol-mismatch-server-client = niezgodność protokołu widoku słonecznego: serwer { $proto }, klient { $value }

decodes-you-transmit-s-everyone-else = Nadajesz { $off } s { $after } wszystkich innych — zwykły powód, dla którego wywołania zostają bez odpowiedzi. Zsynchronizuj zegar komputera.

publicsdr-noise-floor-score = ocena poziomu szumu { $snr }

publicsdr-up-khz-i-q = do { $khz } kHz I/Q

txaudio-gr-gate-de-ess-comp = Redukcja: bramka { $gate_gr_db } de-esser { $deess_gr_db } kompr. { $comp_gr_db } ogr. { $limiter_gr_db }

amp-h-step = ~{ $l_step } µH · krok { $l_step2 }

amp-pf-step = ~{ $c_step } pF · krok { $c_step2 }

time-utc-and-local = { $utc } UTC · { $local } lokalnego

winlink-to-list = do { $to }

winlink-cc-list = dw { $cc }

spots-n-of-total = { $n } z { $total }

wefax-n-of-total = { $n } z { $total }

ais-range-bearing = { $km } km na { $bearing }°

rtl-sdr-hf-mode-off = Wył. (tylko tuner, od 24 MHz w górę)

rtl-sdr-hf-mode-auto = Automatycznie

rtl-sdr-hf-mode-direct-q = Bezpośrednie próbkowanie (gałąź Q)

rtl-sdr-agc-manual = Ręcznie (bez AGC)

rtl-sdr-agc-tuner = AGC tunera

rtl-sdr-agc-rtl = Cyfrowe AGC RTL

rtl-sdr-agc-both = AGC tunera + RTL

line-state-none = Brak

line-state-high = Wysoki

line-state-low = Niski

elad-tx-input-usb-audio = Dźwięk USB

elad-tx-input-mic = Mikrofon

elad-tx-input-auto = Auto

elad-tx-input-leave = Zostaw jak ustawione w radiu

tr-usdx-audio-one-cable = Jeden kabel (dźwięk w strumieniu CAT)

tr-usdx-audio-sound-card = Karta dźwiękowa USB (jack 3,5 mm)

spy-server-format-uint8 = 8 bitów (najwęższe pasmo)

spy-server-format-int16 = 16 bitów

spy-server-format-float32 = 32 bity zmiennoprzecinkowe

sound-format-iq = I/Q (stereo)

sound-format-demod-audio = Zdemodulowany dźwięk

sdr-play-duo-tuner-tuner1 = Tuner 1 (50 Ohm / Hi-Z)

sdr-play-duo-tuner-tuner2 = Tuner 2 (50 Ohm)

sdr-play-duo-role-diversity = Druga antena (diversity / tłumienie zakłóceń)

sdr-play-duo-role-second-radio = Drugie radio, na własnej częstotliwości

sdr-play-agc-off = Wył. (ręczne wzmocnienie p.cz.)

sdr-play-agc-hz5 = 5 Hz

sdr-play-agc-hz50 = 50 Hz

sdr-play-agc-hz100 = 100 Hz

pluto-ptt-off = Wył.

pluto-ptt-gpo01 = GPO0 = RX, GPO1 = TX

pluto-ptt-gpo23 = GPO2 = RX, GPO3 = TX

pluto-duplex-fdd = FDD (oba naraz)

pluto-duplex-tdd = TDD (jeden naraz)

pluto-agc-manual = Ręcznie

pluto-agc-slow-attack = Wolny atak

pluto-agc-fast-attack = Szybki atak

pluto-agc-hybrid = Hybrydowy

parity-none = Brak

parity-even = Parzysta

parity-odd = Nieparzysta

kenwood-send-ts2000 = Styl TS-2000 (TX;)

kenwood-send-ts590 = Styl TS-590 (TX1;)

digi-mode-usb = USB

digi-mode-data = DIGI

digi-mode-radio = Sterowane przez radio

cw-keying-cat = Kluczownik radia (CAT)

cw-keying-audio = Karta dźwiękowa (MCW)

alert-sound-ding = Dzwonek

alert-sound-two-tone = Dwa tony

alert-sound-triplet = Trzy tony

alert-sound-warble = Trel

alert-sound-digital = Cyfrowy

alert-reply-tone = Ton

alert-reply-voice = Głos

alert-reply-both = Ton + głos

icom-model-ic7300 = IC-7300

icom-model-ic7300-mk2 = IC-7300MK2

icom-model-ic705 = IC-705

icom-model-ic7760 = IC-7760

icom-model-ic905 = IC-905

icom-model-ic9700 = IC-9700

icom-model-ic7610 = IC-7610

icom-model-ic7100 = IC-7100

icom-model-ic7410 = IC-7410

icom-model-ic7600 = IC-7600

icom-model-ic7700 = IC-7700

icom-model-ic7800 = IC-7800

icom-model-ic9100 = IC-9100

icom-model-ic7200 = IC-7200

icom-model-ic7000 = IC-7000

icom-model-other = Inny (adres ustaw ręcznie)

backend-auto = Wykryj automatycznie (SoapySDR / CAT)

backend-soapy = SoapySDR

backend-cat = CAT / Audio

backend-hpsdr = HPSDR (sieć)

backend-tci = TCI (sieć)

backend-icom-net = Icom LAN (sieć)

backend-smart-sdr = SmartSDR / FlexRadio (sieć)

backend-pluto = PlutoSDR (sieć)

backend-rtl-sdr = RTL-SDR (USB)

backend-rtl-tcp = RTL-SDR przez rtl_tcp (sieć)

backend-spy-server = SpyServer (sieć)

backend-spy-server-vfo = SpyServer VFO+FFT, wąskie pasmo (sieć)

backend-kiwi-sdr = KiwiSDR / Web-888 (sieć)

backend-rx888 = RX-888 (USB)

backend-airspy-hf = Airspy HF+ (USB)

backend-airspy = Airspy R2 / Mini (USB)

backend-hack-rf = HackRF One / Pro (USB)

backend-sdr-play = SDRplay RSP (USB)

backend-elad = ELAD FDM-DUO / FDM-S (USB)

backend-lime = LimeSDR + LimeRFE (LimeSuite)

backend-hydra-sdr = HydraSDR RFOne (USB)

backend-fobos = RigExpert Fobos SDR (USB)

backend-usb-audio = Radio z dźwiękiem USB (karta dźwiękowa)

backend-none = Nieskonfigurowane

cat-family-xiegu = Xiegu

cat-family-icom = Icom

cat-family-yaesu = Yaesu

cat-family-kenwood = Kenwood

cat-family-elecraft = Elecraft

cat-family-elad = ELAD

cat-family-qrp-labs = QRP Labs

cat-family-rs-hfiq = RS-HFIQ

cat-family-tr-usdx = (tr)uSDX

cat-family-rigctld = Hamlib rigctld (sieć)

cat-family-flrig = flrig (sieć)

publicsdr-its-interface = jego interfejs

airspy-gain-linearity = Liniowość (najlepsze przy silnych sygnałach)

airspy-gain-sensitivity = Czułość (najlepsze przy słabych sygnałach)

ais-kind-class-a = Klasa A

ais-kind-class-b = Klasa B

ais-kind-base-station = stacja bazowa

ais-kind-sar-aircraft = samolot SAR

ais-kind-aid-to-navigation = znak nawigacyjny

ais-kind-sart = SART / MOB / EPIRB

ais-kind-craft = jednostka towarzysząca

alert-event-called = Stacja mnie woła

alert-event-cq = CQ, na które mógłbym odpowiedzieć

alert-event-new-dxcc = Nowy kraj DXCC

alert-event-new-dxcc-band = Nowy kraj na tym paśmie

alert-event-new-grid = Nowy lokator

audio-routing-both = Lewy + prawy

audio-routing-left = Tylko lewy

audio-routing-right = Tylko prawy

button-mode-momentary = Przytrzymanie

button-mode-toggle = Przełącznik

contest-mode-none = Brak

contest-mode-eu-vhf = EU VHF Contest

converter-tx-off = Wył. przy konwersji

converter-tx-transverter = Przez ten sam konwerter

converter-tx-own = Własne przesunięcie

cw-engine-neural = NEURONOWY

cw-engine-timing = CZASOWY

decode-sort-none = Brak

decode-sort-signal = SNR

decode-sort-distance = Odl.

decode-sort-country = Kraj

diversity-mode-cancel = Cancel — wytłum źródło zakłóceń

diversity-mode-combine = Combine — odbiór zbiorczy

dxped-mode-normal = Normalny

dxped-mode-hound = Hound

dxped-mode-fox = Fox

fail-safe-refuse-tx = Odmów nadawania

fail-safe-warn-only = Nadawaj mimo to, ostrzegaj

ftp-security-plain = FTP (bez szyfrowania)

ftp-security-explicit-tls = FTPS jawne (AUTH TLS)

ftp-security-implicit-tls = FTPS niejawne

hpsdr-filter-board-none = Brak — wyjścia zostają wyłączone

hpsdr-filter-board-n2adr = Płytka filtrów N2ADR

hpsdr-filter-board-alex = Kod pasma Alex / Hermes (Zeus, HiQSDR, Quisk)

hpsdr-filter-board-custom = Własna — moja tabela poniżej

hpsdr-io-rx-input-radio = Własne wejście radia

hpsdr-io-rx-input-io-board = Płytka IO J9

hpsdr-io-rx-input-io-board-pure-signal = Płytka IO J9, PureSignal przy nadawaniu

hydra-sdr-gain-linearity = Liniowość (najlepsze przy silnych sygnałach)

hydra-sdr-gain-sensitivity = Czułość (najlepsze przy słabych sygnałach)

icom-rx-source-af = AF — demoduluje radio

icom-rx-source-if12k = P.cz. 12 kHz — demoduluje sdroxide

icom-scope-span-radio = Jak ustawione w radiu

icom-scope-span-khz2-5 = 5 kHz (±2,5k)

icom-scope-span-khz5 = 10 kHz (±5k)

icom-scope-span-khz10 = 20 kHz (±10k)

icom-scope-span-khz25 = 50 kHz (±25k)

icom-scope-span-khz50 = 100 kHz (±50k)

icom-scope-span-khz100 = 200 kHz (±100k)

icom-scope-span-khz250 = 500 kHz (±250k)

icom-scope-span-khz500 = 1 MHz (±500k)

ism-family-weather = POGODA

ism-family-meter = LICZNIKI

ism-family-home-auto = DOM

ism-family-lo-ra = LORA

ism-family-unidentified = NIEZNANE

ism-protocol-la-crosse-it = LaCrosse IT+

ism-protocol-fine-offset = Fine Offset

ism-protocol-bresser = Bresser

ism-protocol-z-wave = Z-Wave

ism-protocol-homematic = Homematic

ism-protocol-rtl433 = rtl_433

ism-protocol-unidentified = niezidentyfikowany

js8-speed-normal = NORMALNA

js8-speed-fast = SZYBKA

js8-speed-turbo = TURBO

js8-speed-slow = WOLNA

lime-aux-role-off = Nieużywane

lime-aux-role-diversity = Druga antena (diversity / tłumienie zakłóceń)

lime-aux-role-pure-signal = Sprzężenie zwrotne nadawania (predystorsja PureSignal)

lookup-provider-none = Wył.

lookup-provider-qrz = QRZ.com

lookup-provider-ham-qth = HamQTH

mail-folder-inbox = ODEBRANE

mail-folder-outbox = DO WYSŁANIA

mail-folder-sent = WYSŁANE

mail-folder-archive = ARCHIWUM

mouse-button-middle = Środkowy

mouse-button-extra1 = Wstecz (dodatkowy 1)

mouse-button-extra2 = Dalej (dodatkowy 2)

orbit-rings-none = brak

orbit-rings-curated = wybrane

orbit-rings-all = wszystkie

qso-step-idle = Bezczynny

qso-step-wait-cq = Czekam na CQ

qso-step-calling-cq = Wołam CQ

qso-step-tx-grid = Tx lokator

qso-step-tx-report = Tx raport

qso-step-tx-r-report = Tx R+raport

qso-step-tx-rr73 = Tx RR73

qso-step-tx73 = Tx 73

qso-step-confirming = Potwierdzanie

rds-standard-auto = Auto

rds-standard-rds = RDS

rds-standard-rbds = RBDS

region-r1 = Region 1 — Europa, Afryka, Bliski Wschód, Azja Północna

region-r2 = Region 2 — Ameryki

region-r3 = Region 3 — Azja Południowa i Wschodnia, Australazja, Pacyfik

relative-mode-absolute = Bezwzględny (suwak)

relative-mode-sign-magnitude = Względny: znak/moduł

relative-mode-twos-complement = Względny: uzupełnienie do dwóch

relative-mode-binary-offset = Względny: środek na 64

relay-link-off = Brak

relay-link-serial = Płytka przekaźników USB (szeregowa)

relay-link-serial-lines = Linia RTS/DTR portu szeregowego

relay-link-hid = Płytka przekaźników USB (HID)

relay-link-cm108 = GPIO karty dźwiękowej CM108/CM119

relay-link-gpio = Linia GPIO w Linuksie

relay-link-command = Polecenie zewnętrzne

relay-role-unused = Nieużywany

relay-role-sdr-antenna = Uziemiaj antenę SDR

relay-role-amplifier = Kluczuj wzmacniacz / przekaźnik T/R

relay-role-aux = Pomocniczy

relay-role-band-decoder = Dekoder pasm (filtr / transwerter)

rfe-channel-wb1000 = Szerokopasmowo 1 – 1000 MHz

rfe-channel-wb4000 = Szerokopasmowo 1 – 4 GHz

rfe-channel-ham0030 = KF, do 30 MHz

rfe-channel-ham0070 = 6 m / 4 m (50 – 70 MHz)

rfe-channel-ham0145 = 2 m (140 – 150 MHz)

rfe-channel-ham0220 = 1,25 m (220 – 225 MHz)

rfe-channel-ham0435 = 70 cm (400 – 450 MHz)

rfe-channel-ham0920 = 33 cm (902 – 928 MHz)

rfe-channel-ham1280 = 23 cm (1220 – 1420 MHz)

rfe-channel-ham2400 = 13 cm (2,3 – 2,5 GHz)

rfe-channel-ham3500 = 9 cm (3,3 – 3,7 GHz)

rfe-channel-cell-band01 = Pasmo komórkowe 1

rfe-channel-cell-band02 = Pasmo komórkowe 2

rfe-channel-cell-band03 = Pasmo komórkowe 3

rfe-channel-cell-band07 = Pasmo komórkowe 7

rfe-channel-cell-band38 = Pasmo komórkowe 38

rfe-channel-not-selected = Nic nie wybrano

rfe-link-off = Niepodłączony

rfe-link-serial = Własny kabel USB (szeregowy)

rfe-link-board = Przez LimeSDR (GPIO / I²C)

rfe-mode-control-auto = Automatycznie (według okablowania)

rfe-mode-control-rx = Zawsze odbiór

rfe-mode-control-tx = Zawsze nadawanie

rfe-mode-control-tx-rx = Zawsze oba (tylko rozdzielone złącza)

rifp-encoding-auto = Auto

rifp-encoding-png = PNG

rifp-encoding-jpeg = JPEG

rifp-encoding-raw = Surowy

rifp-encoding-rle8 = RLE8

rifp-encoding-zlib = Zlib

rifp-encoding-group4 = G4

rifp-encoding-group3 = G3

sense-line-off = Niepodłączona

sense-line-cts = CTS

sense-line-dsr = DSR

sense-line-dcd = DCD (wykrywanie nośnej)

shift-simplex = SIMPLEX

shift-minus = −

shift-plus = +

speed-slow = Wolno

speed-medium = Średnio

speed-fast = Szybko

speed-faster = Szybciej

speed-fastest = Najszybciej

tls-verify-system = Magazyn zaufania systemu

tls-verify-pinned = Przypięty odcisk

tls-verify-off = Nie sprawdzaj

tone-mode-off = OFF

tone-mode-ctcss = CTCSS

tone-mode-dcs = DCS

upload-naming-sequence = image1 … imageN (w kółko)

upload-naming-original = Oryginalna nazwa pliku

settings-alerts-say = POWIEDZ

settings-alerts-say-hint = Usłysz ten alarm wypowiedziany

settings-alerts-say-need-voice = Wybierz Głos albo Ton + głos, żeby go usłyszeć

settings-alerts-say-voice-off = Włącz głos w Ustawienia → Wygląd → Zapowiedzi głosowe

settings-alerts-speaks = mówi: { $text }

settings-picup-keep = zachowaj

jtty-starting-receiver = uruchamiam odbiornik JTTY…

jtty-receive-audio-level = Poziom dźwięku odbioru

jtty-sending = {" "}WYSYŁAM{" "}

jtty-sent-once-note = Wiadomość jest wysyłana raz, gdy naciśniesz TX — JTTY jest asynchroniczne, więc nie ma okresu do czekania i nic się nie powtarza.

signalid-title = ID SYGNAŁU

signalid-tuned-now = Teraz nastrojone

signalid-passband = pasmo przepustowe { $bw }

signalid-band = pasmo { $band }

signalid-find = Szukaj

signalid-find-hint = FT8, meteoryt, pogoda, samoloty…

signalid-candidates = kandydaci dla tej częstotliwości: { $n }

signalid-matches = pasujące do „{ $query }”: { $n }

signalid-nothing-fits = Nic w katalogu nie pasuje do tej częstotliwości, trybu i pasma przepustowego.

signalid-no-match = Żaden wpis w katalogu do tego nie pasuje.

signalid-open-url = Otwórz { $url }

jtty-listening-note = Słucham. Transmisje JTTY zaczynają się w dowolnej chwili — wiadomość pojawia się tu chwilę po usłyszeniu.

recjobs-title = NAGRANIA

recjobs-finished = Zakończono „{ $name }”

recjobs-skipped = Pominięto „{ $name }” — już nagrywa

recjobs-recording-name = Nagrywam „{ $name }”

recjobs-new-job = + NOWE ZADANIE

recjobs-recording = ● nagrywanie

recjobs-none = Brak zaplanowanych nagrań — naciśnij + NOWE ZADANIE, żeby dodać.

recjobs-done = gotowe

recjobs-edit = edytuj

recjobs-del = usuń

recjobs-station = Stacja

recjobs-station-hint = BBC World Service

recjobs-kind = Rodzaj

recjobs-start-utc = Start (UTC)

recjobs-for = Przez

recjobs-save = ZAPISZ

recjobs-kind-audio = Dźwięk

recjobs-kind-iq = I/Q

recjobs-kind-both = Oba

navtex-hunting = szukam

navtex-hunting-hint =
    Jeszcze nic nie jest czytane.
    
    Prawie zawsze chodzi o strojenie. NIE wpisuj ogłaszanej liczby (518) w pole częstotliwości: NAVTEX podaje się jako kanał, a ten program słucha tuż poniżej. Zamiast tego kliknij przycisk 518 powyżej — ustawia właściwą częstotliwość za Ciebie (516,300).
    
    Jeśli wyraźnie jest silny sygnał, a tekst nadal jest bez sensu, naciśnij REV: przychodzi odwrócony.
    
    Pamiętaj też, że NAVTEX to rozkład, a nie rozmowa: stacja brzegowa nadaje przez dziesięć minut co cztery godziny, więc cisza jest przez większość czasu normalna. Musisz słuchać wtedy, gdy przypada Twoja stacja. A 518 kHz ożywa dopiero nocą — ciche pasmo w dzień to nie zepsuty dekoder.

navtex-sensitivity-hint =
    Czułość — jak łatwo dekoder łapie i trzyma sygnał.

navtex-auto-hint = Wraca do progów wzorcowych (0). Podświetlone, gdy aktywne.

navtex-tune-dial-usb-below-channel = Dostrój tutaj częstotliwość (USB, 1,710 kHz poniżej kanału).

enigma-need-more = daj mu więcej szyfrogramu do pracy

enigma-title = ENIGMA

enigma-no-cables = bez kabli

enigma-thin = cienki

enigma-rotor = Wirnik

enigma-window-hint = Grundstellung — kliknij, żeby przesunąć wirnik

enigma-input-hint = pisz albo używaj klawiszy powyżej

enigma-clear = WYCZYŚĆ

enigma-copy = KOPIUJ ⇄

enigma-solve-note = LÖSEN — wklej szyfrogram. Podaj słowo-klucz (crib), którego spodziewasz się w wiadomości, dla tekstu z kablami; bez niego łamacz radzi sobie z maszyną bez łącznicy.

enigma-crib = Crib

enigma-solve = ZŁAM

enigma-flaw = Litera nigdy nie szyfruje się sama na siebie — dba o to bęben odwracający. To wada prawdziwej maszyny i na niej łamacz odcina możliwości.

knowncalls-no-table = Ten tryb nie prowadzi tablicy znaków. To dekoder FT8/FT4 haszujący znaki — wszystko inne nie ma tu nic do pokazania.

knowncalls-not-asked = Jeszcze nie zapytano — naciśnij ODŚWIEŻ.

knowncalls-nobody = Jeszcze nikogo. Stacja jest dodawana w chwili, gdy zostanie usłyszana z pełnym znakiem — CQ, raport z oboma znakami jawnie albo samo wywołanie 11 m.

knowncalls-title = ZNANE STACJE

knowncalls-intro = Każdy znak, który zahaszowane <...> na tym odbiorniku może teraz nazwać. Hasza nie da się odczytać wstecz — stacja pojawia się tu dopiero, gdy zostanie usłyszana z pełnym znakiem, i do tego służy samo wywołanie 11 m.

knowncalls-find-hint = znak, kraj, prefiks…

knowncalls-refresh = ODŚWIEŻ

knowncalls-capped = najnowsze { $shown } z { $total } — ODŚWIEŻ, żeby zapytać ponownie, lista to migawka

knowncalls-known = znane: { $shown }

knowncalls-matches =
    { $n } { $n ->
        [one] pasujący
        [few] pasujące
       *[other] pasujących
    }

knowncalls-no-match = Żadna znana stacja do tego nie pasuje.

knowncalls-no-country = brak kraju — to nie znak, który zna ta tablica

uvpacket-starting-receiver = uruchamiam odbiornik UVPacket…

uvpacket-frames-count = ramki: { $n }

uvpacket-frames-count-hint = Ramki zdekodowane od startu odbiornika.

uvpacket-intro = Tryb pakietowy dla prywatnych grup VHF/UHF. Dostrój częstotliwość na kanał grupy; podtryb jest wykrywany z każdej ramki.

uvpacket-nothing-yet = Jeszcze nic. UVPacket milczy między transmisjami — zostaw go na kanale i czekaj na paczkę.

uvpacket-app-seq = aplikacja { $app } · sekw. { $seq }

uvpacket-click-read-frame = Kliknij, żeby przeczytać całą ramkę.

uvpacket-bps-net = { $bps } bps netto

uvpacket-sub-mode = Podtryb

uvpacket-app-type = Typ aplikacji

uvpacket-payload-bytes = { $n } bajtów

dsc-starting-receiver = uruchamiam odbiornik DSC…

dsc-seq-tone = sekw. { $n } · ton { $pct }%

dsc-seq-tone-hint = Sekwencje, które doszły do znacznika końca, i jak czysto rozdzielają się dwa tony.

dsc-nothing-yet = Jeszcze nic. DSC milczy między statkami — zostaw go na kanale i czekaj na paczkę.

dsc-marginal-hint = Znak nie przeszedł kontroli BCH — pokazane pola mogą być błędne.

dsc-click-read-sequence = Kliknij, żeby przeczytać całą sekwencję.

dsc-marginal-caps-hint = Co najmniej jeden znak nie przeszedł kontroli BCH. Sekwencja jest pokazana, bo alarm o niebezpieczeństwie, który dotarł niedoskonale, i tak warto przeczytać.

dsc-category = Kategoria

dsc-nature = Rodzaj

dsc-caller-mmsi = MMSI wołającego

dsc-target-mmsi = MMSI adresata

dsc-alert-time = Czas alarmu

dsc-working-ch = Kanał roboczy

dsc-raw-symbols = Surowe symbole

dsc-none = (brak)

setup-suffix-cq = { " " }cq

setup-suffix-tries = { " " }prób

setup-window = okno

setup-south = południowej

setup-west = zachodniej

setup-message-templates = Szablony wiadomości  { $tokens }

setup-ft8-decoder-effort-hint =
    Jak mocno dekoder FT8 pracuje nad słabymi sygnałami.
    
    Szybkie — jedno przejście, bez odejmowania sygnałów: najszybciej, najmniej dekodowań.
    Normalne — płaskie wieloprzebiegowe odejmowanie: ~0,4 s w ruchliwej szczelinie, kilka dekodowań mniej niż Głębokie.
    Głębokie — przejście z punktami kontrolnymi jak w WSJT-X: ~1,2 s i najwięcej dekodowań (domyślne).
    
    Dotyczy tylko drugiej partii dekodowań; zwykłe przejście jest zawsze wydawane pierwsze, więc odpowiedź nigdy nie jest przez to wstrzymywana.

setup-auto-cq-repeats-hint = Ile wywołań CQ robi jedna seria, zanim się skończy. 0 to brak własnego limitu: serię i tak ograniczają watchdog nadawania i zatrzymanie po bezczynności.

setup-auto-cq-then-listen-hint = Po tych wywołaniach CQ przełącz AUTO CQ na AUTO RX i słuchaj dalej zamiast całkiem się zatrzymywać. Wył. — seria się kończy.

setup-auto-call-retries-hint = Ile razy wołana jest jedna stacja, zanim seria z niej zrezygnuje i przejdzie dalej w kolejce.

setup-auto-session-hint = Jak długo może trwać seria bez obsługi, niezależnie od tego, nad czym pracuje. 0 to brak własnego limitu.

setup-serial-contests-hint = Zawody z numerami — ARRL RTTY Roundup i CQ WPX przez FT8: raport sygnału i numer kolejny (albo stan USA), bez lokatora. CQ idzie jako CQ RU.

setup-tx-level-fm-hint =
    Jak głośno paczka tego trybu jest podawana do radia, które samo ją moduluje — a w FM to jest dewiacja, bo nadajnik FM zamienia poziom dźwięku na odchylenie częstotliwości i nie ma ALC, które by to wyłapało. Packet 1200 baud chce około 3 kHz, gdy głos chce 5, więc pełna skala na wejście danych ustawione pod głos daje za dużą dewiację — co słuchaczowi brzmi zupełnie normalnie, a nikomu się nie dekoduje. Zmniejszaj, aż inne stacje Cię zgłoszą, albo ustaw poziom w radiu.
    
    Ten poziom należy tylko do tego trybu. Tryb, którego nigdy nie ustawiałeś, startuje od wartości FM, a tryby wstęgowe od własnej — więc dewiacja ustawiona dla 1200 baud nigdy nie trafia do FT8.

setup-tx-level-ssb-hint =
    Jak głośno relacja tego trybu jest podawana do radia, które samo ją moduluje — radio CAT na swojej karcie dźwiękowej, FLEX, Icom przez port sieciowy. Na wstędze to jest wysterowanie modulatora: zmniejszaj, aż ALC radia ledwo się rusza, a moc ustaw w radiu, bo ALC pracujące na emisji o stałej obwiedni to właśnie rozpryski. Wysterowanie trafia tu do rejestru mocy radia, a nie do jego dźwięku, więc to jest właściwy poziom.
    
    Ten poziom należy tylko do tego trybu: FT8, RTTY, PSK i MCW mają każdy własny, bo nie obciążają modulatora tak samo. Ten sam suwak jest na pasku nadawania, gdzie dosięgniesz go podczas nadawania.

setup-repeats-hint-base = Wywołania jednej stacji bez odpowiedzi, zanim przejdzie się dalej. Wołanie CQ jest wyłączone z tego.

setup-repeats-hint-duration = { " " }Przy długości szczeliny { $mode } ({ $slot } s) to około { $mins } min.

setup-repeats-hint-disables = { " " }0 to wyłącza.

setup-repeats-hint-11m = { " " }Na 11 m to też kończy serię CQ: watchdog nadawania jej nie przerywa, bo stacja odpowiadająca na CQ powinna się zgłosić w ciągu około 30 s, a zegar nie odróżni świeżej serii od zastałej.

setup-symbol-home-station = Stacja domowa

setup-symbol-car = Samochód

setup-symbol-truck = Ciężarówka

setup-symbol-van = Furgonetka

setup-symbol-motorcycle = Motocykl

setup-symbol-bicycle = Rower

setup-symbol-person-on-foot = Pieszy

setup-symbol-motorhome = Kamper

setup-symbol-boat = Łódź

setup-symbol-yacht = Jacht

setup-symbol-light-aircraft = Lekki samolot

setup-symbol-balloon = Balon

setup-symbol-digipeater = Digipeater

setup-symbol-i-gate = I-gate

setup-symbol-repeater = Przemiennik

setup-symbol-weather-station = Stacja pogodowa

setup-symbol-hospital = Szpital

setup-symbol-portable-campsite = Portable / kemping

wefax-receiving-progress = odbiór { $min } min · linie: { $lines }

wefax-listening = słucham

wefax-status-hint =
    Czekam na mapę.
    
    WEFAX to rozkład, a nie rozmowa: stacja nadaje mapy o ustalonych porach, więc wybrana częstotliwość przez większość dnia milczy — to normalne. Użyj przycisku STACJE, żeby wybrać jedną i sprawdzić godzinę.
    
    Jeśli sygnał jest, ale obraz wychodzi jednym płaskim tonem (cały szary, cały czarny albo cały biały), to wina strojenia albo szybkości — użyj odczytu +0 Hz i regulacji IOC/szybkości oraz sprawdź, czy wpis w STACJE zgadza się z tym, co jest nadawane.

wefax-centre = ŚRODEK

wefax-centre-hint = Przesuń częstotliwość o { $sign }{ $off } Hz, żeby podnośna znów była na 1900 Hz — odbiornik jest odstrojony o { $off } Hz, co zamienia mapę w białą kartkę.

wefax-auto-start-hint = Zacznij mapę, gdy słychać ton startu 300 Hz (IOC 576) albo 675 Hz, albo — jeśli ton zginął w zaniku lub pod nośną — gdy dotrze kilka sekund sygnału fazowania; zakończ trwającą i sfazuj nową, gdy przyjdzie następna transmisja, niezależnie od tego, czy przed nią był ton stopu. Nośna na kanale niczego nie zaczyna.

wefax-fit = DOPASUJ

wefax-save-chart-hint = Zapisz mapę z ekranu na tym komputerze, tyle, ile dotarło

wefax-waiting-for-chart = Dostrój rozkład faksu w USB i czekaj na początek mapy (ton startu albo sygnał fazowania) albo naciśnij START, żeby zacząć w środku mapy.

wefax-carrier-dial-note = nośna { $carrier } · częstotliwość { $dial } kHz (USB −1,9k)

wefax-carrier-note-hint = Przycisk stacji podaje publikowaną nośną; podnośna radiofaksu jest 1900 Hz nad nią, więc częstotliwość jest celowo o 1,9 kHz niższa. Dostrój na samą nośną, a sygnał wypadnie poza pasmo przepustowe.

contest-title = ZAWODY

contest-intro = Wybierz zawody i wpisz, co wysyłasz. Log działa w każdym trybie — wpisz wymianę dla CW albo SSB, a strona FT8 wypełnia ją sama tam, gdzie zawody mają układ FT8.

contest-you-send = { "  " }wysyłasz: { $exchange }

contest-they-send = { "  " }oni wysyłają: { $exchange }

contest-cb-note = Aktywność CB / 11 m: raport i dowolna wymiana tekstowa — wpisz w nią kanał, imię albo obszar, którego używa aktywność.

contest-your-exchange = Twoja wymiana

contest-start = START

contest-score-line = QSO { $qsos } · { $points } pkt · { $mults } mnoż. · WYNIK { $total }

contest-rate = { $r10 } w 10 min · { $r60 }/godz.

contest-stop = STOP

contest-estimate = wynik jest szacunkowy — rozstrzyga organizator

contest-call = ZNAK

contest-dupe = DUPLIKAT

contest-sent = WYSŁ.

contest-rcvd = ODEBR.

contest-sending = wysyłam { $rst }

contest-sending-ours = wysyłam { $rst } { $ours }

contest-log = LOGUJ

packet-callsign-hint = znak

packet-via-hint = przez

aprs-filter-hint = filtr

aprs-msg-sent = wysłana

aprs-msg-ack = potw.

aprs-msg-rejected = odrzucona

aprs-reply-chip = odpowiedz

aprs-to-hint = do

aprs-message-hint = wiadomość

aprs-raw-chip = SUROWE

fsq-to-button = DO

fsq-del-chip = USUŃ

macros-column-key = klawisz

macros-column-button = przycisk

macros-column-sends = wysyła

macros-label-hint = etykieta

macros-add = DODAJ

macros-note-placeholders = { $mycall } i { $mygrid } są wypełniane w chwili wysyłania wiadomości.

macros-buttons-note = Każdy przycisk wysyła cały swój tekst naraz. F1–F9 naciskają pierwsze dziewięć, o ile nic na ekranie nie ma klawiatury.

vdl2-col-sig = SYG.

vdl2-col-age = WIEK

vdl2-command = polecenie

vdl2-response = odpowiedź

vdl2-frame-hint = ramka

vdl2-suffix-messages = { " " }wiadomości

vdl2-suffix-stations = { " " }stacji

ale-words-count = słowa: { $n }

ale-waiting-audio = Czekam na dźwięk…

ale-no-words-yet = Jeszcze brak słów. Dostrój kanał ALE (np. 8992 albo 11175 kHz USB) i czekaj na wywołanie.

atchat-role-master = GŁÓWNA

atchat-role-backup = ZAPASOWA

atchat-me = ja

dab-sub-channel = { " " }· podkanał { $n }

dab-starting-receiver = uruchamiam odbiornik DAB…

dab-no-ensemble-yet = jeszcze bez nazwy multipleksu — czy na tym kanale jest transmisja DAB?

dab-window-stats = { $mhz } MHz · ramki: { $frames } · FIB: { $fibs }

dab-volume-meter-hint = Stacja tak, jak ją słyszysz, lewy i prawy kanał — oraz głośność: przeciągnij albo kliknij wzdłuż pasków albo użyj kółka. Kliknij go, a strzałki zmieniają ją krokami. Działa na ekranie zablokowanym kłódką.

rade-searching = szukam

rfpaint-swl-note = Malowanie w.cz. to tryb tylko do nadawania — w SWL nie ma nic do pokazania.

cw-hand-key-arm-hint = Uzbrój kluczownik i używaj manipulatora USB. Styki idą do silnika, który robi kropki i kreski z szybkością nadawania — tutaj, a nie w panelu, więc czasy nie są zaokrąglane do klatki. Pole nadawania jest wtedy zablokowane, a tekst w kolejce porzucany. Klucz sztorcowy w tym samym pudełku też działa: wybierz typ Klucz sztorcowy.

cw-own-keyer-hint =
    To radio nadaje z własnego kluczownika: tekst idzie przez port sterowania, a radio odmierza elementy, więc między ręką a eterem nie ma niczego, czym mógłby sterować klucz — manipulator tak samo jak klucz sztorcowy.
    
    Żeby kluczować ręcznie, ustaw kluczowanie CW na „Karta dźwiękowa (MCW)” w Ustawienia → Radio. Radio jest wtedy trzymane na wstędze, a własny sidetone kluczownika jest nadawany jako dźwięk — tą drogą idzie klucz sztorcowy.

cw-no-paddle-found = nie znaleziono manipulatora — wybierz go w Ustawienia → CW

cw-msg-hint = Twoje własne przyciski wiadomości — wymiana w zawodach, odpowiedź z imieniem i QTH, TNX 73 GL. Każdy wysyła cały swój tekst naraz, a F1–F9 naciskają pierwsze dziewięć. Podróżują z konfiguracją stacji, więc klient zdalny też je ma.

wspr-clear-rx = WYCZYŚĆ RX

wspr-rx-count = odebrane: { $n }

wspr-sort-dist = ODL.

wspr-sort-country = KRAJ

wspr-tx-enable = TX WŁĄCZ

wspr-stop-tx = STOP TX

wspr-listening-as = Słucham jako { $call } w { $sent } — ustawione na karcie Ogólne w Ustawieniach.

wspr-set-callsign-grid-label-spots = Ustaw swój znak i lokator na karcie Ogólne w Ustawieniach, żeby podpisywać swoje spoty.

schedule-source-mine = moje

schedule-all-of-them = wszystkie

schedule-title = PROGRAMY

schedule-at = O

schedule-now-chip = TERAZ

schedule-set-time = ustaw czas

schedule-find-hint = BBC, 6185, 15.4 MHz…

schedule-target = Obszar

schedule-any = dowolny

schedule-source = Źródło

schedule-all-hint = Każdy pobrany rozkład w jednym magazynie. Stacja podana w dwóch z nich pojawia się dwa razy — właśnie dla tego szczegółu jest to okno; panadapter pokazuje jedną nazwę.

schedule-favs = ★ ULUBIONE

schedule-favs-hint = Tylko stacje, którym dałeś gwiazdkę

schedule-all-favs = ⭐ WSZYSTKIE

schedule-all-favs-hint = Oznacz jako ulubioną każdą stację z rozkładu i pokazuj ich opisy na wodospadzie, dopóki to jest włączone. Kliknij ponownie, żeby wyczyścić wszystkie ulubione.

schedule-solar-time = CZAS LOKALNY

schedule-solar-time-hint = Pokazuj w każdym wierszu czas lokalny w miejscu nadajnika. To zegar Słońca — cztery minuty na stopień od jego długości geograficznej — a nie urzędowa strefa czasowa, więc nie wie nic o czasie letnim ani granicach stref.

schedule-map = POKAŻ MAPĘ

schedule-map-hint = Otwórz SŁUCHAJ — ten rozkład jako mapę. Wybierz na niej stację, zapisz, co usłyszałeś, i zaloguj to. Wybrana stacja przechodzi razem

schedule-on-air = na antenie o { $time } UTC: { $count }

schedule-now = teraz

schedule-solar-hover = { $local } lokalnego czasu słonecznego w { $site }, { $lon }°

schedule-favourite-hint = Oznacz tę stację jako ulubioną

rc-radio-classic = RADIO KLASYCZNE

rc-bands = Pasma

rc-mem-programs = Pamięci · Programy

rc-recall-band-mode-frequency-and = Przywołaj: pasmo, tryb, częstotliwość i filtr naraz

rc-no-memories-yet-store-one-with-mem = jeszcze brak pamięci — zapisz jedną przyciskiem PAM na górnym pasku

rc-broadcast-schedule-what-is-on-when = Rozkład radiofonii — co, kiedy i gdzie nadaje

rc-bw-this-mode-has-one-fixed = BW — ten tryb ma jedno stałe pasmo przepustowe

rc-bw-click-next-filter-right-click = BW — kliknięcie: następny filtr · prawy: poprzedni · kółko: krok

rc-step = KROK

rc-step-click-next-tuning-step-right = KROK — kliknięcie: następny krok strojenia · prawy: poprzedni · kółko: krok

rc-agc-click-next-speed-right-click = AGC — kliknięcie: następna szybkość · prawy: poprzednia · kółko: krok

rc-open = OTWARTA

rc-sql-click-open-back-to-the-last = SQL — kliknięcie: otwórz / wróć do ostatniego progu · kółko: podnieś albo obniż próg

rc-s-meter = S-METR

rc-wheel-on-a-digit-click-upper-lower = kółko nad cyfrą · kliknięcie górnej/dolnej połowy ± · prawy zeruje · dwukrotne kliknięcie, żeby wpisać

rc-music = MUZYKA ♪

rc-speech = MOWA

rc-stereo-the-19-khz-pilot-is-locked = Stereo — pilot 19 kHz zsynchronizowany — kliknij, żeby przejść na mono

rc-mono-the-broadcast-stereo-decode = Mono — dekodowanie stereo radiofonii jest wyłączone — kliknij, żeby je włączyć

rc-mono-noise-reduction-is-on-and = Mono — redukcja szumów jest włączona, a stereo ustępuje jej

rc-mono-no-19-khz-pilot-the-station = Mono — brak pilota 19 kHz: stacja nadaje mono albo sygnał jest za słaby

rc-stereo = STEREO

rc-group-broadcast = RADIOFONIA

rc-group-ham = AMATORSKIE

rc-group-air = LOTNICZE

rc-group-marine = MORSKIE

rc-cap-lw-mw-fm = DŁ / ŚR · FM

rc-cap-shortwave = KF · KRÓTKIE

rc-cap-amateur-bands = PASMA AMATORSKIE

rc-cap-airband = PASMO LOTNICZE

rc-cap-marine = MORSKIE VHF · MF

rc-cap-cb = CB

rc-preset-fm-ext = FM rozsz. 64–87,5

rc-mem-n = PAM { $id }

settings-controls-down = w dół

settings-controls-rev = rev

antenna-antenna = ANTENA

antenna-cutting-lengths = Długości do cięcia

antenna-the-frequency-to-cut-for = Częstotliwość, pod którą ciąć

antenna-optimizing = Optymalizuję…

antenna-tune-the-yagi-s-element-lengths = Dostrój długości elementów i odstępy Yagi według wybranego celu. Lokalne wspinanie w wątku w tle; okno da się używać, gdy to trwa.

antenna-solved = Rozwiązano

antenna-optimized-yagi = Zoptymalizowana Yagi

antenna-obstacles-approximate = Przeszkody (w przybliżeniu)

antenna-trees = Drzewa

antenna-in-leaf = z liśćmi

antenna-ridge = Grzbiet

dab-channel-received-mhz = Odebrany kanał { $channel } { $mhz }

dab-no-channel-received = Nie odebrano kanału

dab-channel-received = Odebrany kanał { $channel }

dab-slideshow = POKAZ SLAJDÓW

dab-no-picture-yet = stacja nie wysłała jeszcze obrazu

dab-no-station-chosen = nie wybrano stacji

dab-no-logo-yet = jeszcze brak logo

dab-playing = ▶ gra

dab-chosen = wybrana

dab-no-text-yet = stacja nie wysłała jeszcze tekstu

dab-clear-channel-hint = Wyczyść ten kanał i jego stacje. SKAN znajdzie go ponownie.

dab-clear-all-channels = × wyczyść wszystkie kanały

dab-clear-all-channels-hint = Zapomnij wszystkie kanały i stacje na nich. SKAN znajdzie je ponownie; gwiazdki zostają.

dab-n-stations = stacje: { $n }

dab-scanning-progress = skanuję { $channel } · { $at }/{ $n } · znaleziono { $found }

dab-clear-station-hint = Usuń tę stację z listy. Następny SKAN przywróci ją, jeśli multipleks nadal ją nadaje.

dab-prev = WSTECZ

dab-prev-hint = Poprzednia stacja na liście.

dab-preset = ULUBIONA

dab-preset-hint = Daj tej stacji gwiazdkę albo ją zabierz.

dab-next = DALEJ

dab-next-hint = Następna stacja na liście.

dab-pty-hint = Pokazuj na liście typ programu każdej stacji.

dab-stop-sweep-hint = Zatrzymaj przeszukiwanie tutaj. To, co dotąd znalazło, zostaje.

dab-scan-hint = Przejdź przez każdy blok Pasma III i zachowaj te, które niosą stacje.

swl-title = DZIENNIK SWL

swl-new = + NOWY

swl-jobs = ZADANIA

swl-jobs-hint = Zaplanowane nagrania — nagraj pasmo o ustalonej porze

swl-sigid = ID SYGNAŁU

swl-sigid-hint = Co jest na tej częstotliwości? Przewodnik po sygnałach według częstotliwości, trybu i szerokości pasma

swl-replay = POWTÓRZ

swl-replay-hint = Odtwórz ostatnie dwie minuty zamiast na żywo — złap identyfikację stacji, którą właśnie przegapiłeś

swl-report = RAPORT

swl-report-hint = Skopiuj ten odbiór jako raport do wysłania stacji

swl-stats-heard = słyszane: { $n }

swl-stats-reported = zgłoszone: { $n }

swl-stats-qsl = QSL: { $n }

swl-stats-pirates = pirackie: { $n }

swl-stats-hint = Cały dziennik — filtry Pokaż go nie zmieniają

swl-antenna = Antena

swl-antenna-hint = Long wire 20 m, pętla MLA-30, mini-whip …

swl-antenna-tip = Trafia do wiersza Antenna: w raporcie odbioru

swl-tone = Barwa

swl-tone-on = wł.

swl-tone-bass = Niskie

swl-tone-mid = Średnie

swl-tone-treble = Wysokie

swl-report-copied = Raport skopiowany do schowka — wklej go do programu pocztowego. Nie udało się otworzyć żadnego programu pocztowego.

swl-show = Pokaż

swl-find-hint = stacja, język, miejsce …

swl-find-tip = Dopasowuje stację, język, miejsce nadajnika i notatki

swl-all-bands = Wszystkie pasma

swl-all-days = Wszystkie dni

swl-pirates-only = Tylko pirackie

swl-pirates-only-tip = Tylko stacje bez licencji

swl-adif-tip = Zapisz cały dziennik jako ADIF — zapisy odbioru, a nie łączności

swl-csv-tip = Zapisz cały dziennik jako CSV, jeden wiersz na odbiór

swl-shown-of = { $shown } z { $n }

swl-empty = Jeszcze nic nie zalogowano — dostrój stację i naciśnij + NOWY.

swl-transmitted-from = nadawane z { $site }

swl-click-to-copy = (kliknij, żeby skopiować)

swl-addr-btn = adres

swl-mail-btn = e-mail

swl-mark-sent = wysłany

swl-recall = przywołaj

swl-recall-tip = Dostrój z powrotem na tę częstotliwość i tryb — sprawdź, czy stacja wróciła

swl-edit = edytuj

swl-del = usuń

swl-no-match = Żaden odbiór nie pasuje do filtra — WYCZYŚĆ pokazuje wszystkie.

swl-form-new = NOWY ODBIÓR

swl-form-edit = EDYTUJ ODBIÓR

swl-station-hint = Radio Taiwan International

swl-language-hint = angielski

swl-received = Odebrano

swl-received-hint = Twój lokator

swl-email = E-mail

swl-email-hint = raporty odbioru

swl-email-tip = Trafia do wiersza Send to: w raporcie

swl-postal = Poczta

swl-postal-hint = ulica, miasto, kraj

swl-postal-tip = Zapasowy adres raportu, gdy nie ma e-maila

swl-heard = Słyszano

swl-smeter = S-metr

swl-report-label = Raport

swl-judged = oceniony

swl-report-sent = Raport wysłany

swl-not-yet = jeszcze nie

swl-qsl-received = QSL otrzymana

swl-awaiting = czeka

swl-notes = Notatki

swl-notes-hint = notatki o programie

swl-pirate = Piracka

swl-pirate-tip = Emisja bez licencji — stacja nadająca poza jakimkolwiek przydziałem. Dziennik oznacza ją flagą piracką.

swl-mail-why-no-address =
    Ta stacja nie ma adresu e-mail — poszukaj go w oknie ROZKŁAD albo wpisz tutaj, a to stanie się dostępne.
    
    Raport odbioru to uprzejmość, którą stacja czyta i na którą odpowiada kartą QSL; bez adresu nie ma dokąd go wysłać.

swl-mail-why-bad-address = Ten adres e-mail nie jest jednym adresem, więc nie jest używany — raport doręczony obcemu, który nigdy nie słyszał stacji, jest gorszy niż żaden.

swl-mail-why-ok =
    Napisz raport odbioru i otwórz go w programie pocztowym.
    
    Obraz i nagranie dźwięku dołączasz tam sam — ten program nie umie włożyć pliku do wiadomości.

swl-mail-report = WYŚLIJ RAPORT…

antenna-feed-ohms = zasilanie ≈ { $r } Ω

antenna-takeoff = kąt startu { $deg }°

antenna-director = direktor { $n }

antenna-reflector = reflektor

antenna-driven = aktywny

antenna-gap = odstęp { $v } m

antenna-az = az

antenna-depth = głębokość

antenna-height = wysokość

antenna-attenuation = tłumienie na kierunku 0°: { $att } dB

morse-no-paddle-found-connect-one-then = nie znaleziono manipulatora — podłącz go, a potem otwórz ponownie ten panel

morse-send-with-a-paddle-played-here = Nadawaj manipulatorem — odtwarzane tutaj, nigdy na antenie

morse-no-paddle-found-in-dev-input-by-id = Nie znaleziono manipulatora w /dev/input/by-id. Podłącz go i otwórz ponownie ten panel. Działa kluczownik, który zgłasza swoje dwa styki (często jako przyciski myszy); taki, który sam robi kluczowanie jambiczne i wysyła naciśnięcia, nie działa.

morse-reverse = ODWRÓĆ

morse-swap-dit-and-dah-the-switch-on = Zamień kropkę i kreskę. Przełącznik w wielu manipulatorach robi to w samym kluczu; to jest na wypadek, gdy jest w drugiej pozycji.

morse-stop-key = STOP KLUCZ

morse-start-key = START KLUCZ

morse-key-the-character-above-the-keyer = Wykluczuj znak powyżej. Kluczownik robi czyste kropki i kreski — Ty wybierasz łopatkę i długość przerwy. Dotknięcie to jeden element; przytrzymaj, żeby powtarzać.

morse-the-sending-drill-needs-a-linux = Ćwiczenie nadawania wymaga pulpitu Linuksa i manipulatora.

morse-send-correct = dobrze: { $want }

morse-send-heard = usłyszano { $got }, oczekiwano { $want }

morse-send-received = odebrano: { $text }

amp-title-model = AMP · { $model }

amp-state-off = OFF

amp-state-on = ON

amp-relay-dn = DÓŁ

amp-relay-up = GÓRA

amp-band-unknown = NIEZN.

amp-needle-top = GÓRA

decodes-not-uploaded = ⚠ { $services } nie wysłano

decodes-not-uploaded-hint = Łączność jest w lokalnym logu, ale wysyłanie się nie udało. Sprawdź token i połączenie w Ustawienia → Spoty, a potem wyślij ją ponownie z dziennika.

decodes-logged-to = ↑ zalogowano do { $services }

decodes-logged-to-hint = Wysłano też do internetowych dzienników ustawionych na przyjmowanie każdej nowej łączności.

decodes-known = ZNANE

decodes-known-hint = Każdy znak, który zahaszowane <...> może tutaj teraz rozwiązać, z jego krajem. Hasza nie da się odczytać wstecz — stacja pojawia się dopiero, gdy zostanie usłyszana z pełnym znakiem, i do tego służy samo wywołanie 11 m.

decodes-ignored-clear = ignorowane: { $n } · wyczyść

decodes-auto-tx-frequency-hint =
    Wybieraj naszą częstotliwość nadawania automatycznie: najcichsze miejsce w okresie, w którym nadajemy, a nie częstotliwość tego, komu odpowiadamy — on nadaje w drugim okresie, więc jego częstotliwość nic nie mówi o tym, kto tam jest, gdy kluczujemy. Wył. NIE trzyma częstotliwości: odpowiada na częstotliwości wołanej stacji. Żeby trzymać, użyj Trzymaj TX.
    
    Jedno pasmo jest wyjątkiem: na 11 m norma WSJT-CB to odpowiadać na CQ na tonie wołającego i zostać tam przez całą łączność, więc szukanie jest pomijane, a odpowiedź na CQ stoi na częstotliwości, na której ją usłyszano, niezależnie od tego ustawienia.

decodes-muted-caps = WYCISZONA

decodes-muted-hint = Wyciszona na tę sesję — kliknij, żeby znów ją słyszeć

decodes-ignore-hint = Ignoruj tę stację do końca sesji: znika z listy dekodowań, przestaje uruchamiać alarmy i nigdy nie jest proponowana trybowi automatycznemu. Nic nie jest w jej sprawie wysyłane ani nadawane, a ponowne uruchomienie sdroxide ją przywraca.

decodes-qso-complete-hint = Łączność jest zakończona i w lokalnym logu. Jest tu trzymana przez kilka minut, żeby można było ponownie wysłać ostatnią wiadomość, jeśli druga stacja powtórzy swoją — nic więcej nie jest należne.

decodes-slot-even = parzysta

decodes-slot-odd = nieparzysta

decodes-before = przed

decodes-after = po

decodes-beam-hint = Skieruj antenę na lokator tej stacji

decodes-queue-next = następna

decodes-queue-waiting = czeka

decodes-setup-hint = USTAWIENIA — tożsamość stacji i szablony wspólne dla tych trybów QSO

decodes-auto-armed-hint =
    { $role } jest uzbrojony. Kliknij, żeby zatrzymać.
    
    { $note }
    
    Krok silnika: { $step } — stacja odpowiadająca na CQ jest brana tylko w CallingCq bez trwającej łączności.

decodes-auto-rx-hint = Odpowiadaj bez obsługi na CQ nowej stacji i nigdy sam nie wołaj CQ. Odpowiada tylko znakom, których jeszcze nie ma w logu. Tempo nadaje watchdog nadawania, a zatrzymanie po bezczynności go rozbraja.

decodes-auto-continuous-hint = Cały przebieg bez obsługi: zakończ QSO, zrób tego, kto Cię woła, odpowiedz stacji wołającej CQ i wołaj CQ tylko wtedy, gdy nie ma nic innego. Działa, dopóki go nie zatrzymasz{ $until }. { $bound }

decodes-auto-or-minutes-up = { " " }albo nie minie { $n } minut

decodes-auto-cq-run-unlimited = Każda seria CQ nie ma własnego limitu wywołań.

decodes-auto-cq-run-bounded = Każda seria CQ jest ograniczona własną liczbą wywołań.

decodes-auto-no-call-limit = Brak własnego limitu wywołań — serię kończy watchdog i zatrzymanie po bezczynności.

decodes-auto-after-calls-listen = Po { $repeats } wywołaniach przełącza się na AUTO RX i słucha dalej.

decodes-auto-after-calls-stop = Po { $repeats } wywołaniach się zatrzymuje.

decodes-auto-cq-hint = Wołaj CQ bez obsługi i rób tego, kto odpowie. { $bound } Za krótka seria, a ciche pasmo Cię nie usłyszy; za długa, a nadajnik siedzi na częstotliwości, na której nikt nie odpowiada.

decodes-auto-stopped-by-operator = { $role } zatrzymany przez operatora

decodes-cont = ciągły

settings-servers-decoded-text-udp = Zdekodowany tekst przez UDP

settings-servers-decoded-text-udp-note = Jeden wiersz JSON na dekodowanie, dla Twojego własnego skryptu: rodzina FT8, WSPR i zdekodowane wiersze każdego trybu klawiaturowego (CW, RTTY, PSK, Olivia, THOR, MFSK, DominoEX, Hell), każdy z częstotliwością, na której go usłyszano. Rozgłaszanie WSJT-X powyżej to protokół dla logów i nie ma wiadomości dla tych trybów, dlatego to istnieje osobno.

settings-servers-decoded-text-udp-hint = host:port, przez UDP. Puste to wyłączone — domyślnie. Tylko wyjście: nic na tym gnieździe nie może dotknąć radia. Nazwa jest rozwiązywana, gdy naciśniesz ZASTOSUJ.

settings-servers-rotator-note = Kieruje antenę z napędem na satelitę, na którym jest blokada, albo ręcznie z okna ROTOR i z map. Domyślnie to demon Hamlib rotctld (uruchom np. „rotctld -m 603 -r /dev/ttyUSB0” dla rotora GS-232B albo „rotctld -m 1”, żeby wypróbować bez sprzętu) — jeden demon obsługuje każdy rotor, którym steruje Hamlib. Sterownikiem na porcie szeregowym można też sterować bezpośrednio.

settings-servers-connection = Połączenie

settings-servers-rotctld-port-hint = 4533 to domyślny port rotctld

settings-servers-baud-hint = Większość sterowników pracuje na 9600

settings-servers-pstrotator-note = Własny port UDP PSTRotatora. W jego Setup włącz UDP Control; odpowiada na polecenia na tym porcie i odsyła na następnym.

settings-servers-el = el

settings-servers-persist-re-connect-rotator = Zapisz i połącz (ponownie) z rotorem

settings-servers-tci-note = Pozwala programom obsługującym TCI sterować tym radiem: częstotliwość i tryb, szerokopasmowe I/Q, dźwięk odbioru i dźwięk nadawania. W WSJT-X wybierz typ radia SunSDR (TCI), wskaż ten adres i ustaw PTT na TCI.

settings-servers-decoded-text-udp-format = Każdy wiersz to jeden datagram zakończony znakiem nowej linii: { $example }

settings-servers-transport-rotctld = Hamlib rotctld (TCP)

settings-servers-transport-easycomm = EasyComm II (szeregowy)

settings-servers-transport-gs232 = Yaesu GS-232 (szeregowy)

settings-servers-transport-pstrotator = PSTRotator (UDP)

spots-active = AKTYWNE

spots-closing = ZAMYKA SIĘ

spots-none-left-in-the-window = nic nie zostało w oknie

spots-openings = OTWARCIA

spots-band-opening-detections-paths = Wykryte otwarcia pasma: ścieżki, których ostatnia aktywność skoczyła ponad ich własny 3-godzinny poziom bazowy

spots-save-the-spots-you-can-see-as-a = Zapisz widoczne spoty jako plik KML — Google Earth i każde inne narzędzie mapowe, które go czyta. Tylko z włączonych filtrów i tylko spoty z pozycją, bo pinezka bez współrzędnych to pinezka na złym końcu świata.

spots-no-spots-to-save-the-filters-are = Brak spotów do zapisania — wszystkie filtry są wyłączone

spots-bc-all = BC WSZYSTKIE

spots-bc-tuned = BC NASTROJONA

spots-which-broadcasters-the-waterfall =
    Które stacje radiofoniczne podpisuje **wodospad**.
    
    { "**" }BC NASTROJONA** to ustawienie domyślne i zasada bebepipa: nazwa stacji, na którą jesteś nastrojony, i nic więcej — pasmo opisane od końca do końca to ściana nazw nad pasmem przepustowym, które próbujesz czytać.
    
    { "**" }BC WSZYSTKIE** podpisuje każdą stację, którą rozkład ma teraz na antenie, gdziekolwiek jest — tego chcesz, przeglądając pasmo, a nie słuchając jednej stacji. Nie mówi nic o tym, czy przycisk BC powyżej w ogóle pokazuje stacje radiofoniczne.

app-rx-only-hint = To radio może tylko odbierać — nie ma nadajnika do kluczowania.

spots-n-calls = znaki: { $n }

spots-opening-hover = Ścieżka na paśmie { $band } z { $from } do { $to }: ostatnie 15-minutowe okno skoczyło ponad 3-godzinny poziom bazowy ścieżki — ostatnio wołający: { $calls }

spots-download-unsupported = { $source } nie dało się pobrać na tej platformie

spots-kml-partial = Zapisano { $placed } z { $total } — reszta nie ma pozycji i nie da się ich przypiąć

spots-net-log = LOG SIECI ({ $n })

decodes-beam = ANTENA

aircraft-hfdl-aircraft = Samolot HFDL { $id }

aircraft-no-icao = brak adresu ICAO (HFDL)

aircraft-provenance = { $source }, { $age } temu

aircraft-label-flight = Lot

aircraft-label-registration = Rejestracja

aircraft-label-position = Pozycja

aircraft-label-altitude = Wysokość

aircraft-label-speed = Prędkość

aircraft-label-track = Kurs

aircraft-label-last-message = Ostatnia wiadomość

aircraft-label-type = Typ

aircraft-label-operator = Przewoźnik

aircraft-label-origin = Skąd

aircraft-label-destination = Dokąd

aircraft-label-online = Online

aircraft-missing-flight = jeszcze nie słyszano — niesie to ADS-B albo VDL2

aircraft-missing-registration = jeszcze nie słyszano — niesie to tylko VDL2

aircraft-missing-position = jeszcze nie słyszano — ADS-B albo raport pozycji VDL2 lub HFDL

aircraft-missing-adsb = jeszcze nie słyszano — niesie to ADS-B

aircraft-missing-message = jeszcze brak — VDL2 albo dźwięk ACARS, gdy VDL2 nazwie samolot

aircraft-online-unavailable-disabled = online niedostępne — przełącznik Online jest wyłączony

aircraft-online-unavailable-no-station = online niedostępne — nie ma stacji do zapytania; dane z radia to wszystko, co jest

aircraft-online-unavailable-unauthorized = online niedostępne — nie zalogowano do stacji

aircraft-online-unavailable-retry = wyszukiwanie online nie powiodło się — za chwilę spróbuje ponownie

aircraft-switch-no-answer = stacja nie odpowiedziała

aircraft-switch-not-signed-in = nie zalogowano do stacji

aircraft-switch-refused = stacja odrzuciła żądanie

aircraft-switch-too-old = stacja nie oferuje tego przełącznika (za stara?)

aircraft-switch-failed = stacja nie mogła tego zmienić

aircraft-online-source = adsbdb, przez stację

aircraft-asking-station = pytam stację

aircraft-provenance-radio = radio

aircraft-provenance-radio-online = radio + online

aircraft-provenance-online = online

aircraft-photo-credit = Zdjęcie: { $photographer } / Planespotters

rotor-no-antenna-rotator-is-configured = Nie skonfigurowano rotora antenowego.

rotor-set-one-up-in-settings-servers-a = Skonfiguruj go w Ustawienia ▸ Serwery — demon Hamlib rotctld albo sterownik na porcie szeregowym. Potem kieruj antenę z tej tarczy, ze znaku albo z mapy.

rotor-halt-the-antenna-where-it-is = Zatrzymaj antenę tam, gdzie jest

rotor-park = PARKUJ

rotor-hand-the-antenna-back-to-the = Oddaj antenę z powrotem blokadzie satelity — śledzi satelitę, a parkuje, gdy go nie ma.

rotor-point = SKIERUJ

rotor-dx-country = Kraj DX

rotor-set-your-grid-locator-settings = Ustaw swój lokator (Ustawienia ▸ Ogólne), żeby kierować na kraj.

rotor-connected = Połączono — antena na { $az }°

rotor-not-connected-why = Nie połączono: { $e }

rotor-beam = Antena { $az }° az  { $el }° el

rotor-target = cel { $az }° / { $el }°

rotor-park-hover = Obróć na kierunek parkowania ({ $az }° / { $el }°)

rotor-country-bearing = { $name } — kierunek { $az }°

aircraft-switch-no-station = nie ma stacji do przełączenia

aircraft-title = SAMOLOTY

aircraft-mode-adsb-hover = ADS-B, 1090 MHz — samoloty z pozycją, wysokością i prędkością

aircraft-mode-hfdl-hover = HFDL, łącze danych KF — samoloty nad oceanami i biegunami, z ich raportów pozycji

aircraft-mode-vdl2-hover = VDL2, łącze danych VHF — wiadomości z samolotów; niewiele zawiera pozycję

aircraft-mode-acars-hover = ACARS — krótkie wiadomości między samolotami a ziemią

aircraft-badge-online = online

aircraft-badge-history = historia

aircraft-stats-total = samoloty: { $n }

aircraft-stats-most-first = Najczęstsze najpierw

aircraft-stats-empty = Jeszcze brak samolotów. Tabele wypełniają się z ADS-B, VDL2, HFDL i ACARS; nic tutaj nie potrzebuje internetu.

aircraft-stats-relay-note = Model, przewoźnik i trasa liczą tylko samoloty, o które przekaźnik już odpowiedział — otwórz kartę w Kartach, żeby jeden wyszukać.

aircraft-stats-known-kinds = znane: { $known } · rodzaje: { $kinds }

aircraft-and-more = i jeszcze { $more }

aircraft-show = Pokaż

aircraft-aviation = Lotnictwo

aircraft-cards-chip = Karty { $n }

aircraft-cards-hover = Każdy samolot usłyszany na ADS-B, VDL2, HFDL i ACARS, po jednej karcie — trzymane przez dziesięć minut, niezależnie od tego, w jakim trybie jest teraz radio

aircraft-watch-chip = Obserwowane { $n }{ $suffix }

aircraft-watch-hover = Samoloty, o których chcesz być informowany, według znaku albo rejestracji — listę prowadzi stacja, a alarm pokazuje się, gdy jeden pojawi się w eterze

aircraft-stats-chip = Statystyki

aircraft-stats-hover = Najczęstsze kategorie, linie, modele, przewoźnicy i trasy wśród samolotów, które zna ta stacja — liczone najpierw z radia, z kartami przekaźnika jako uzupełnieniem

aircraft-export = Eksportuj

aircraft-export-csv-hover = Zapisz samoloty jako tabelę CSV do arkusza: ostatnie 24 godziny stacji, jeśli prowadzi historię, w przeciwnym razie to, co słychać teraz. Bez pozycji.

aircraft-export-json-hover = Zapisz samoloty jako JSON: ostatnie 24 godziny stacji, jeśli prowadzi historię, w przeciwnym razie to, co słychać teraz. Bez pozycji.

aircraft-watch-intro = Znaki i rejestracje, o których chcesz być informowany. Listę prowadzi stacja, więc jest taka sama na każdym ekranie; alarm przychodzi, gdy któryś się pojawi albo wróci po dziesięciu minutach nieobecności w eterze.

aircraft-watch-needs-station = Listę obserwowanych prowadzi stacja, z którą jesteś połączony. Połącz się z jedną, żeby jej używać.

aircraft-watch-reading = Wczytuję listę…

aircraft-watch-cannot-read = Nie można odczytać listy: { $why }.

aircraft-watch-input-hint = KLM1234 albo PH-BXA

aircraft-watch-add = Dodaj

aircraft-watch-sending = Wysyłam…

aircraft-watch-empty = Na liście jeszcze nic nie ma.

aircraft-watch-on-air = teraz w eterze

aircraft-watch-remove = Usuń

aircraft-watch-alerts = Alarmy

aircraft-watch-clear = Wyczyść

aircraft-watch-none-yet = Jeszcze żadnych.

aircraft-cards-empty = Jeszcze nie słychać samolotów. Karty wypełniają się z ADS-B, VDL2, HFDL i ACARS — naciśnij jeden z nich i słuchaj. Nic tutaj nie potrzebuje internetu.

aircraft-cards-no-match = Żaden samolot nie pasuje do „{ $query }”.

aircraft-history-hover = Pokaż, gdzie ten samolot był w ostatniej dobie, z własnego zapisu stacji. Pyta Twoją stację, nigdy internet.

aircraft-copy-summary = Kopiuj podsumowanie

aircraft-copy-summary-hover = Skopiuj tę kartę jako tekst: co wiadomo i skąd pochodzi każdy wiersz. Pozycja i ostatnia wiadomość są pominięte.

aircraft-asking-station-dots = pytam stację…

aircraft-not-changed = Nie zmieniono: { $why }.

aircraft-loading-photo = wczytuję zdjęcie…

aircraft-radio-is-on = Radio jest w { $mode } — naciśnij { $label }, żeby słuchać. To jest to, co { $label } usłyszał wcześniej.

aircraft-no-adsb = Jeszcze nie słychać ADS-B.

aircraft-hfdl-off = Dekoder HFDL jest wyłączony — naciśnij HFDL, żeby go włączyć.

aircraft-vdl2-starting = Uruchamiam dekoder VDL2…

aircraft-no-view = { $label } nie ma tu widoku.

textmodem-waiting-modem = czekam na modem…

textmodem-locked = ZSYNCHRONIZOWANY

textmodem-no-frame = BRAK RAMKI

textmodem-locked-hint = Ramka jest śledzona. Jest przyjmowana tylko wtedy, gdy korelacja synchronizacji, złożona z dwunastu ramek, wyraźnie odstaje od własnego zera, a autokorelacja okresu ramki mówi, że ramka jest obecna.

textmodem-sync-readout = synchr. { $sync } (zero { $null })

textmodem-sync-hint = Różnicowa korelacja synchronizacji złożona po każdej fazie ramki i mediana po tych fazach — zero, które musi pobić. Zmierzone z eteru: 0,85 na 4285 wobec 0,14 na silnej nośnej PSK innego trybu.

textmodem-frame-readout = ramka { $acf }

textmodem-frame-hint = Jaka część ramki powtarza się ramkę później. 4285 powtarza swoje 80 symboli synchronizacji, więc 0,3-0,6; nośna innego trybu daje około 0,03.

textmodem-refs-readout = wzorce { $a }/{ $b }/{ $c }

textmodem-refs-hint = Skupienie trzech bloków wzorcowych po deskramblingu. Przed skramblowaniem wszystkie to symbol 0, więc poprawna ramka sprowadza każdy z nich do jednego punktu — 0,7 i więcej. Szesnaście symboli szumu daje 0,25.

textmodem-rate-hint = Co może powiedzieć konstelacja. Każda szybkość niekodowana dzieli konstelację z kodowaną, więc szybkości kodowane potrzebują Annex E, żeby je rozróżnić — a ich zawartość potrzebuje FEC z Annex E, żeby ją odczytać.

textmodem-offset-frames = { $offset } Hz · ramki: { $n }

textmodem-offset-frames-hint = Przesunięcie nośnej, co do którego zgadzają się bloki wzorcowe, i ile ramek zdemodulowano w tej sesji.

textmodem-som-readout = SOM { $best }/32 · wiad.: { $n }

textmodem-som-hint = Wzorzec początku wiadomości z Annex E i jak blisko niego doszło wyjście dekodera. Szum siedzi około 16 z 32; transmisja kodowana dochodzi do dwudziestu kilku nawet wtedy, gdy zanik przeszkadza w dopasowaniu, a dopasowanie nazywa szybkość kodowaną i zaczyna wiadomość. Kod i przeplot dekodują sygnał wygenerowany dokładnie, ale żadnej stacji kodowanej nie odczytano jeszcze z eteru, więc dopasowanie tutaj to pierwsze, czego się spodziewać, gdy się trafi.

textmodem-rx-only = TYLKO RX

textmodem-rx-only-hint = Dekoder tego trybu jest przeniesiony i czyta swoje nagrania; jego modulator nie jest jeszcze napisany, więc połowa nadawcza jest wyłączona, zamiast odmawiać po fakcie.

textmodem-msg-hint = Twoje własne przyciski wiadomości — warunki pracy, pogoda, standardowa odpowiedź. Każdy wysyła cały swój tekst naraz, a F1–F9 naciskają pierwsze dziewięć. Podróżują z konfiguracją stacji, więc klient zdalny też je ma.

textmodem-weather-chip = {" "}POGODA { $n }{" "}

textmodem-weather-hint =
    Zdekodowane raporty SYNOP i SHIP usłyszane na tym paśmie.
    
    Są trzymane tutaj, a nie na liście dekodowań, bo same liczby nic nie znaczą — i dlatego, że po pogodę w danym miejscu sprzed trzech godzin się wraca.
    
    Wyszukiwane w tekście RTTY na bieżąco, więc tryb musi być dostrojony do shiftu i szybkości stacji. Stacja lądowa nie wysyła pozycji, więc te wiersze mają numer stacji i liczby, ale bez współrzędnych; raport ze statku ma własne.

textmodem-olivia-reverse-hint = Odwróć kolejność tonów w obie strony. Stacja nadająca odwrotnie brzmi jak szum, dopóki to nie jest włączone.

textmodem-olivia-tones-raised = ({ $n } Olivii → 4)

textmodem-ifk-reverse-hint = Odwróć kroki tonów. IFK+ niesie dane w kroku między kolejnymi tonami, więc stacja odbierana na przeciwnej wstędze ma każdy krok ujemny i brzmi jak szum, dopóki to nie jest włączone.

textmodem-domino-hint = { $name } — { $baud } baud, 18 tonów, przyrostowe kluczowanie częstotliwości bez korekcji błędów

textmodem-mt63-long-hint = MT63-{ $label }, szerokość { $bw } Hz — długi przeplot rozkłada paczkę na { $chars } znaków

textmodem-mt63-short-hint = MT63-{ $label }, szerokość { $bw } Hz, krótki przeplot — krótki przeplot rozkłada paczkę na { $chars } znaków

textmodem-mt63-not-offered = 1K i 500L jeszcze niedostępne

textmodem-mt63-not-offered-hint = MT63-1K i długi przeplot 500 Hz czytają się dekoderem wsadowym, ale jeszcze nie przez odbiornik na żywo: synchronizacja szuka fazy symbolu i polaryzacji, ale nie środka pasma, a wyszukiwanie, które to robi, okazało się zamieniać jeden wariant na inny. Zobacz docs/internal/MODE-PROGRESS.md.

textmodem-mfsk-caveat-mfsk8 = { " " }— nagranie z korpusu gubi jeden fragment tekstu; dekoder jest ten sam, którego używa każdy inny wariant

textmodem-mfsk-caveat-mfsk11 = { " " }— nagranie z korpusu gubi początkową grupę przez rozruch resamplera

textmodem-mfsk-hint = { $label } — { $baud } baud, { $tones } tonów, szerokość { $bw } Hz{ $caveat }

textmodem-mfsk-reverse-hint = Odwróć kolejność tonów. Stacja odbierana na przeciwnej wstędze niż ta, na której nadała, przychodzi odbita względem środka i brzmi jak szum, dopóki to nie jest włączone.

textmodem-psk-family = Rodzina

textmodem-psk-family-plain-hint = Rodzina PSK31: jedna różnicowa nośna, bez korekcji błędów

textmodem-psk-family-bpsk63f-hint = Kod odporny przy 62,5 baud, bez przeplotu — jedyny tryb kodowany, który fldigi wysyła bez niego

textmodem-psk-family-robust-hint = Jedna nośna z kodem odpornym i przeplotem 2x2xN

textmodem-psk-family-multi-hint = Kilka nośnych, varicode PSK31 i **bez** kodu — szerzej i szybciej, ale potrzebuje czystego sygnału

textmodem-psk-family-robust-multi-hint = Kilka nośnych **i** kod odporny: najszerszy i najodporniejszy z trybów PSK

textmodem-psk-baud-fast-hint = { $baud } baud — czyta od około sekundy: przy tej szybkości czas synchronizacji odbiornika to jedna trzecia wiadomości

textmodem-psk-baud-hint = { $baud } baud

textmodem-psk-modulation = Modulacja

textmodem-psk-bpsk-hint = Jeden bit na symbol, detekcja różnicowa

textmodem-psk-qpsk-hint = Dwa bity na symbol z kodem o sprawności 1/2, więc jeden bit danych na symbol: ta sama szybkość tekstu co BPSK przy tej samej szybkości, z połową błędów

textmodem-psk-8psk-hint = Trzy bity na symbol, bez kodu: najszybszy z trzech przy danej szybkości i najmniej odporny. Tylko odbiór — nie ma nadajnika ośmiofazowego. Sprawdzone na sygnale syntetycznym: nagrania 8PSK w korpusie testowym nie mają czystej konstelacji

textmodem-psk-coded = kodowany

textmodem-psk-no-code = bez kodu

textmodem-psk-coded-hint =
    { $baud } baud, { $n } { $n ->
            [one] nośna
            [few] nośne
           *[other] nośnych
        }, { $code }, szerokość { $bw } Hz — tylko odbiór: nadajnik kodowanego PSK nie jest napisany

textmodem-psk-wide-bank-hint = { "*" }*Ten szeroki zestaw jeszcze się nie dekoduje.** Jego nośne są na tyle blisko siebie, że filtr odbiornika przy szybkości wejściowej nie umie ich rozdzielić; węższe zestawy czytają swoje nagrania. Nic, co tu słyszysz, nie przepada — to wina odbiornika SDR, a nie sygnału.

textmodem-hell-slant = Pochylenie

textmodem-hell-slant-hint = Korekta zegara próbkowania odbioru. Nagranie, którego kropki przychodzą 0,4 % za długie — zwykła karta dźwiękowa i to, co mierzy nagranie Hell z eteru od SkySweep — wymaga około -4000. Reguluj, aż znaki staną prosto.

settings-net-rbn-enabled-hint = Czytaj światowe skimmery i zasilaj nimi mapę propagacji. Dzięki temu mapa pokazuje pasma, których to radio nie słucha. Nic nie nadaje, nie wymaga konta i używa znaku z karty Ogólne. Spoty RBN nie pojawiają się na liście spotów — to pomiary, a nie zaproszenia. Host nie jest przywiązany do reversebeacon.net: wystarczy każdy węzeł, który mówi tym samym strumieniem telnet.

settings-net-rbn-port-hint = Na reversebeacon.net 7000 to strumień CW/RTTY, 7001 strumień FT8/FT4

settings-net-wavelog-intro = Wavelog to dziennik, który prowadzisz **sam**, pod adresem, który mu dajesz. Łączności zalogowane tutaj są wysyłane do wybranej lokalizacji stacji, a łączności, które już ma, można ściągnąć z powrotem, żeby „już zrobiony” wiedział o QSO zrobionych z innego programu, innego radia albo jego własnego formularza WWW.

settings-net-wavelog-address-hint = Gdzie jest strona główna Wavelog: https://log.example.org albo jego adres w sieci lokalnej. /index.php jest przyjmowane w obu przypadkach.

settings-net-wavelog-key-hint = Klucz API z własnej strony API Wavelog. Do wysyłania potrzebny jest klucz do odczytu i zapisu; klucz tylko do odczytu może jedynie pobierać.

settings-net-pick-one = wybierz jedną

settings-net-test-to-list-locations = przetestuj połączenie, żeby wypisać lokalizacje

settings-net-trust = ZAUFAJ

settings-net-trust-hint = Przyjmuj **ten** certyfikat i żaden inny dla tego serwera. Przypięcie, a nie „przyjmuj wszystko”: jeśli kiedyś się zmieni, połączenie zostanie odrzucone z komunikatem, zamiast po cichu iść do tego, co odpowie pod tym adresem.

settings-net-test-wavelog = Testuj Wavelog

settings-net-test-wavelog-hint = Zapytaj serwer, czy ten adres i klucz działają, i wypisz jego lokalizacje stacji. Najpierw stosuje ustawienia; niczego nie loguje.

settings-net-wavelog-download = Pobieraj łączności z Wavelog

settings-net-every-min = Co (min)

settings-net-locations = Lokalizacje

settings-net-download-now = Pobierz teraz

settings-net-download-now-hint = Ściągnij to, co Wavelog dodał od ostatniego pobrania, i oznacz łączności, które już ma, jako wysłane. Nic, co już jest w dzienniku, nie jest zmieniane.

settings-net-wavelog-upload-note = Automatycznie wysyłane są tylko łączności zalogowane **tutaj**; zaległości Wavelog wysyła się, zaznaczając QSO w dzienniku, więc nic nie opuszcza tego komputera bez Twojego wyboru.

settings-net-broadcast-note = Stacje długo- i krótkofalowe opisane na wodospadzie. Każde źródło poniżej jest pobierane na bieżący sezon nadawczy i pobierane ponownie, gdy sezon się zmienia. Wszystkie trafiają do **jednego magazynu**, więc filtr Źródło w oknie ROZKŁAD pokazuje jedno z nich albo wszystkie.

settings-net-downloaded = pobrano

settings-net-schedules = Rozkłady

settings-net-schedule-yours = Twój

settings-net-download = Pobierz

settings-net-hfcc-hint = HFCC publikuje nazwy stacji w osobnym pliku, więc to wymaga obu. Dopóki go nie ma, mówi o tym, zamiast wczytywać rozkład z gołymi znakami.

settings-net-refetch-hint = Pobierz ponownie kopię na ten sezon, zastępując zapisaną

settings-net-from-file = Z pliku…

settings-net-aoki-file-hint = Weź rozkład Aoki z pliku, który sam zapisałeś — .zip publikowany przez Aoki albo .txt ze środka. Jego strona zmienia adres z sezonem, dlatego to tu jest.

settings-net-eibi-file-hint = Weź rozkład EiBi z jego pliku sked .csv zapisanego na tym komputerze

settings-net-filter-aoki = Rozkład Aoki

settings-net-filter-eibi = Rozkład EiBi

settings-net-download-all = Pobierz wszystko teraz

settings-net-download-all-hint = Pobierz każde źródło, które da się pobrać, zostawiając te, które już działają

settings-net-own-list-note = Twoja własna lista to **rozkład** — to, co spodziewasz się usłyszeć — a nie dziennik odbiorów, który zapisuje to, co faktycznie usłyszałeś. Zaimportuj ją poniżej albo edytuj plik.

settings-net-import-list = Importuj moją listę stacji…

settings-net-import-list-hint = Wczytaj CSV albo zwykłą listę stacji i połącz ją z plikiem powyżej. Częstotliwości mogą być w kHz albo MHz; jednostka jest odczytywana z liczby.

settings-net-filter-station-lists = Listy stacji

settings-net-dx-status = DX — { $body }

settings-net-pin-own = własny — { $pin }…

settings-net-schedule-rows = { $name } transmisje: { $n }

settings-net-schedule-not-downloaded = { $name }     nie pobrano

settings-net-schedule-imported = { $source } { $season } — transmisje: { $n }, teraz w magazynie

settings-net-stations-imported =
    { $n ->
        [one] { $n } stacja z Twojej listy, teraz w magazynie
        [few] { $n } stacje z Twojej listy, teraz w magazynie
       *[other] { $n } stacji z Twojej listy, teraz w magazynie
    }

txaudio-natural = Naturalny

txaudio-ragchews-and-local-contacts-the = Pogawędki i łączności lokalne: odszumiacz, łagodny ekspander w przerwach, lekka kompresja. Brzmi jak Ty, tylko bez pomieszczenia.

txaudio-ssb-everyday = SSB na co dzień

txaudio-everyday-ssb-100-hz-2-9-khz-a = SSB na co dzień: 100 Hz – 2,9 kHz, trochę obecności około 2 kHz, umiarkowana kompresja.

txaudio-ssb-punch-dx = SSB przebojowe / DX

txaudio-weak-signals-and-pileups-a-narrow = Słabe sygnały i pile-upy: wąski głos 300 Hz – 2,7 kHz z mocnym podbiciem obecności, wysterowany w szybki kompresor z obracaczem fazy, dla największej mocy mowy, jaką ma nadajnik. To nie hi-fi.

txaudio-ssb-punch-for-hours-in-a-noisy = Przebojowe SSB godzinami w hałaśliwej stacji: odszumiacz i twarda bramka trzymają wentylatory i następnego operatora z dala od Twoich przerw, a kompresor pracuje jeszcze mocniej.

txaudio-essb-hi-fi = ESSB / hi-fi

txaudio-wide-ssb-or-am-50-hz-4-khz-with = Szerokie SSB albo AM: 50 Hz – 4 kHz z zachowanym dołem, łagodna kompresja i de-esser. Wymaga tak szerokiego filtra nadawania — i cichego pasma.

txaudio-fm-repeater = FM / przemiennik

txaudio-fm-a-steep-300-hz-high-pass-keeps = FM: stromy filtr górnoprzepustowy 300 Hz trzyma głos z dala od tonu CTCSS, góra kończy się na 3 kHz dla kanału, a ogranicznik trzyma dewiację.

txaudio-mobile-noisy-shack = Mobilnie / hałaśliwy shack

txaudio-fans-engine-traffic-the-denoiser-a = Wentylatory, silnik, ruch uliczny: odszumiacz, stromy górnoprzepustowy na 150 Hz i twarda bramka, z kompresją wystarczającą, żeby być ponad tym, co zostało.

txaudio-digital-voice-2 = Głos cyfrowy

txaudio-freedv-rade-the-denoiser-and = FreeDV / RADE: tylko odszumiacz i łagodne wyrównanie poziomu, bez korektora — wokoder woli naturalną mowę. Włącza GŁOS CYFROWY.

txaudio-imported-2 = Zaimportowany

aircraft-history-reason-disabled = stacja nie włączyła swojej historii

aircraft-history-reason-unauthorized = stacja wymaga zalogowania

aircraft-history-reason-no-station = historię prowadzi stacja, z którą jesteś połączony

aircraft-history-reason-unknown = nie zrozumiano odpowiedzi stacji

aircraft-history-show = Pokaż historię

aircraft-history-hide = Ukryj historię

aircraft-label-history = Historia

aircraft-label-first-heard = Pierwszy odbiór

aircraft-label-last-heard = Ostatni odbiór

aircraft-label-track-points = Punkty trasy

aircraft-label-highest = Najwyżej

aircraft-label-callsigns = Znaki

aircraft-label-registrations = Rejestracje

aircraft-history-nothing-kept = dla tego samolotu jeszcze nic nie zapisano

aircraft-history-by-station = przez tę stację

aircraft-history-kept-24h = trzymane przez ostatnie 24 h

aircraft-history-of-kept = z zapisanych punktów

aircraft-history-used-24h = używane w ostatnich 24 h

aircraft-history-seen-24h = widziane w ostatnich 24 h

aircraft-history-looked-up = wyszukano { $age } temu

aircraft-alert-on-air-as = { $entry } jest w eterze jako { $callsign }

aircraft-alert-on-air = { $entry } jest w eterze

aircraft-watch-already = Już jest na liście.

aircraft-watch-absent = Nie ma na liście.

aircraft-watch-invalid = To nie jest znak ani rejestracja: 3 do 10 liter albo cyfr.

aircraft-watch-full = Lista jest pełna: 100 samolotów.

aircraft-stats-category = Kategoria

aircraft-stats-airline = Linia lotnicza

aircraft-stats-model = Model

aircraft-stats-operator = Przewoźnik

aircraft-stats-route = Trasa

aircraft-stats-src-no-station = Liczę samoloty słyszane teraz. Stacja, z którą się łączysz, trzyma ostatnią dobę.

aircraft-stats-src-asking = Pytam stację o ostatnią dobę…

aircraft-stats-src-ready = Ostatnie 24 h zapisane przez stację, plus samoloty słyszane teraz.

aircraft-stats-src-disabled = Stacja nie włączyła swojej historii — liczę samoloty słyszane teraz.

aircraft-stats-src-reason = { $reason } — liczę samoloty słyszane teraz.

aircraft-export-saved-station = Zapisano { $name }: ostatnie 24 godziny stacji.

aircraft-export-saved-local = { $reason }: zamiast tego zapisano samoloty słyszane w ostatnich dziesięciu minutach ({ $n }).

login-remember-this-station = Zapamiętaj tę stację

login-remember-me = ZAPAMIĘTAJ MNIE

login-this-station-keeps-your-sign-in = To stacja trzyma Twoje logowanie, a nie ta strona — nic do wypełniania na innych radiach i nic do zapominania, gdy wychodzisz.

login-not-this-time-this-browser-forgets = Nie tym razem: ta przeglądarka zapomni to po zamknięciu, więc w następnej sesji zostaniesz zapytany ponownie i nic z tego logowania nie zostanie na urządzeniu.

aircraft-label-range = Odległość

aircraft-label-vertical = Pionowo

aircraft-label-emergency = Sytuacja awaryjna

aircraft-from-your-station = od Twojej stacji

aircraft-footer-disabled = online niedostępne — przekaźnik wyłączony na stacji

aircraft-footer-no-station = online niedostępne — nie ma stacji do zapytania

aircraft-footer-unauthorized = online niedostępne — nie zalogowano

aircraft-hover-close = Zamknij (Esc)

aircraft-hover-lookup = Wyszukaj online

aircraft-hover-lookup-hint = Zapytaj przekaźnik tej stacji o ten samolot: typ, przewoźnik, trasa i zdjęcie. Nic nie jest wysyłane, dopóki tego nie naciśniesz.

aircraft-hover-lookup-waiting = trwa inne wyszukiwanie — jedno naraz

aircraft-hover-history-hint = Gdzie ten samolot był w ostatniej dobie, z własnego zapisu Twojej stacji. Pyta Twoją stację, nigdy internet.

auto-stopped-reason = auto zatrzymany: { $reason }

auto-stopped-idle = auto zatrzymany: { $mins } minut bez działania operatora

auto-answering = { $role }: odpowiadam { $call }

auto-caller-went-away = auto: wołający zniknął

auto-nobody-left = auto: nie został nikt do odpowiedzi

auto-calling-cq = { $role }: wołam CQ (nr { $n })

auto-cq-no-answer = auto cq: brak odpowiedzi po { $limit } wywołaniach — słucham (auto rx)

auto-listening = { $role }: słucham

auto-role-stopped = { $role } zatrzymany: { $sentence }

auto-rx-listening = auto rx: słucham

auto-cq-calling = auto cq: wołam CQ

auto-cont-running = auto ciągły: działa

aircraft-search-missing-online = { $missing } z { $total } samolotów bez danych online — otwórz ich kartę

aircraft-search-shown-of = { $shown } z { $total }

aircraft-search-help =
    Szukaj wśród już usłyszanych samolotów: adres (ICAO), znak, rejestracja, typ, przewoźnik albo kategoria. Kilka słów musi pasować wszystkie. Ogranicz słowo do jednego pola przez icao: call: reg: type: op: — na przykład  reg:PH op:KLM.
    Typ i przewoźnik pochodzą z wyszukiwania online stacji, więc są znajdowane tylko dla samolotów, których kartę już wyszukano. Samo wyszukiwanie o nic nie pyta.

aircraft-search-hint = szukaj

aircraft-search-clear = Wyczyść wyszukiwanie

gridtracker-shade-squares-heard-live-decode = Zacieniaj to, co słychać na liście dekodowań na żywo, a nie tylko to, co jest w logu. Wersja mapy dla nasłuchowca: co jest teraz w eterze, na błękitno pod znacznikami zrobionych.

gridtracker-grid-ham = LOKATOR/AMAT.

gridtracker-maidenhead-squares-what-a-ham-log = Kwadraty Maidenhead — to, co ma log krótkofalarski. Znaki CB tu nie trafiają: wymiana na 11 m ma kraj, nigdy lokator.

gridtracker-country-cb = KRAJ/CB

gridtracker-dxcc-countries-at-their-nominal = Kraje DXCC w ich umownym środku — to, co ma log CB, bo wymiana na 11 m nie zawiera lokatora. Znaki krótkofalarskie też tu nie trafiają: to są kraje, a nie kwadraty.

colouredit-paste-a-colour-code-rrggbb-or-r-g = Wklej kod koloru (#RRGGBB albo r, g, b) — albo Cmd/Ctrl+V na próbce

cwkey-thread-failed = nie udało się uruchomić wątku klucza CW: { $error }

cwkey-grab-failed = nie udało się przejąć manipulatora na wyłączność — jego styki mogą też klikać w innych oknach (czy używa go inny program?)

ignore-muted-hover =
    Wyciszone na tę sesję: { $names }.
    
    Wyciszona stacja znika z listy dekodowań, nie uruchamia alarmów, nie jest odczytywana i nigdy nie jest proponowana trybowi automatycznemu jako ta, której trzeba odpowiedzieć. Nic nie jest w jej sprawie nadawane ani wysyłane, a lista jest zapominana po zamknięciu sdroxide — nie ma zapisanej kopii, więc po wieczornym nasłuchu nic nie zostaje ukryte.
    
    Kliknij, żeby odciszyć wszystkie, albo naciśnij przycisk − w wierszu którejkolwiek z nich.

js8-setup-hint = USTAWIENIA — znak, grupy, automatyczna odpowiedź, odstęp beacona i wiadomość statusu

logbook-contest-logger-a-session-dupes-a = Log zawodów — sesja, duplikaty, wynik na żywo i Cabrillo

logbook-up-chip = UP

net-wavelog-stopped = zatrzymane: { $error }

net-wavelog-download-stopped = Pobieranie z Wavelog zatrzymane: { $error }

net-wavelog-new-already-here = nowe: { $added }, już tutaj: { $matched }

net-wavelog-fill-in-first = najpierw trzeba wpisać adres i klucz API

net-wavelog-no-station-location = brak lokalizacji stacji do pobierania — najpierw przetestuj połączenie

publicsdr-could-not-connect = nie udało się połączyć w tej sesji

publicsdr-use-chip = UŻYJ

weather-title = RAPORTY POGODOWE

weather-intro = Kodowane raporty pogodowe ze statków i stacji lądowych, w RTTY na 4583, 7646 i 10100,8 kHz. SHIP idzie około 02:00 i 07:35 UTC, SYNOP około 00:35 i 12:10. Raport jest trzymany tutaj, a nie na liście dekodowań, bo same liczby nic nie znaczą.

weather-nothing-decoded = Jeszcze nic nie zdekodowano. Nie pozostaje nic innego, jak zostawić RTTY włączone w którejś z godzin powyżej — to najcichsze godziny na paśmie.

weather-head-call-day-hour = { $call } — dnia { $day } o { $hour }:00 UTC

weather-head-day = o { $day }:00 UTC

weather-head-report = raport

weather-not-reported = { $label }: nie podano

weather-in-their-words = ich słowami: { $remark }

weather-ago-now = przed chwilą

weather-ago-minute = minutę temu

weather-ago-minutes = { $m } minut temu

weather-ago-hours =
    { $h } { $h ->
            [one] godzinę
            [few] godziny
           *[other] godzin
        } temu

weather-ago-days = { $d } dni temu

adsbmap-tune-hint = kliknij dwukrotnie, żeby dostroić · shift dla drugiej częstotliwości

adsbmap-airport-large = duże lotnisko · elewacja { $elev }

adsbmap-airport-medium = średnie lotnisko · elewacja { $elev }

adsbmap-from-station = { $dist }  { $bear }° od Twojej stacji

adsbmap-aircraft-within =
    { $n } { $n ->
        [one] samolot
        [few] samoloty
       *[other] samolotów
    } w promieniu { $dist }

adsbmap-navaid-mw = { $khz } kHz (fale średnie)

adsbmap-click-to-close = kliknij mapę, żeby zamknąć

adsbpanel-paths = TRASY

adsbpanel-paths-hint = Rysuj trasę każdego lotu jedną linią — gdzie był, przez miejsce, w którym jest, do miejsca, dokąd leci. Wyłączone — trasa jest rysowana jako ślad z kropek.

adsbpanel-nav = NAW

adsbpanel-nav-hint = Lotniska i radiowe pomoce nawigacyjne pod obrazem, z wbudowanych tablic — duże lotniska zawsze, średnie przy bliższym widoku, a pomoce nawigacyjne, gdy widok jest na tyle ciasny, że stacja staje się miejscem. Radiolatarnie średniofalowe, czyli te, które da się usłyszeć, rysowane są własnym kolorem.

adsbpanel-units = Jednostki

adsbpanel-units-hint = Jak zapisywane są wysokość, prędkość, prędkość wznoszenia i odległość w widokach samolotów. Dekoder i eksporty nie są tym objęte.

adsbpanel-age = WIEK

wake-held = ekran trzymany włączony

wake-asking = pytam przeglądarkę…

wake-unsupported = niedostępne tutaj — wymaga przeglądarki, która to ma, i strony https

wake-refused = odrzucone przez przeglądarkę (oszczędzanie energii?)

wake-native = tylko przeglądarka — zainstalowany program stosuje się do ustawień zasilania systemu

tooltipcopy-copied = ✔ Skopiowano

levelslider-hover =
    Poziom wodospadu
    dno { $floor } dB · sufit { $ceil } dB
    
    Przeciągnij albo przewiń, żeby rozjaśnić lub przyciemnić; shift dla kontrastu.
    Ruszenie go wyłącza automatyczne dopasowanie (FIT).

worldmap-no-snr = brak SNR

solar-tune-the-radio-to-this-downlink = Dostrój radio na ten downlink

qo100-width-label = szerokość

qo100-park-label = parkowanie

qo100-led-carrier = nośna

qo100-led-sync = synchr.

ism-band-label = pasmo

amp-none = brak

colormap-classic = Klasyczna

colormap-viridis = Viridis

colormap-gray = Szara

colormap-icom = Icom

colormap-neon = Neon

colormap-synthwave = Synthwave

colormap-matrix = Matrix

colormap-tron = Tron

colormap-amber = Bursztynowa

colormap-rainbow = Tęcza

colormap-blue = Niebieska

colormap-calmer = Spokojniejsza

colormap-compline = Kompleta

colormap-lauds = Laudesy

settings-cb-wide-calls-hint =
    Przyjmuj szerszy kształt znaku 11 m { $wide } — trzy litery w środku, do czterech cyfr po nich — obok { $narrow } z WSJT-CB. Eksperymentalne: samo WSJT-CB odrzuca szerszy kształt, więc znak, który go wymaga, może nie być zrozumiany przez stację WSJT-CB; to poszerza raczej to, co ta stacja słyszy, niż to, co może pewnie wysłać. Wył. zachowuje dokładną gramatykę WSJT-CB.
    
    Ten przełącznik zmienia *kształt*, a nie *długość*: znak 11 m to nadal 11 znaków łącznie z przyrostkiem /P, /MM albo /QRP, więc 19DCG3733/P się mieści, a 19TST1001/QRP nie.

settings-idle-stop-disable = WYŁĄCZ

settings-xvtr-tx-off-hint =
    Wył. przy konwersji: tylko odbiór — wiersz to konwerter, a nie transwerter, i na tym paśmie nic nie jest kluczowane.
    
    Przez ten sam konwerter: działa w obie strony, a nadawanie bierze to samo przesunięcie.

settings-xvtr-drive-hint =
    Górna granica wysterowania nadajnika, gdy wybrany jest ten transwerter, jako procent pełnego. Wejście p.cz. transwertera przyjmuje miliwaty, a wysterowanie właściwe dla własnych pasm radia go zniszczy, więc to najważniejsze pole wiersza. 100% to brak limitu.
    
    Twoje ustawienie Wysterowania jest trzymane pod tym, a nie przesuwane, więc liczba, której używasz na KF, wraca, gdy częstotliwość opuści pasmo.

settings-brown-build-note = Wersja Brown programu sdroxide: program z głównego projektu plus pasmo obywatelskie 11 m, nasłuch krótkofalowy i dekodowanie. Działa jak zwykła stacja amatorska z dodanymi tymi pasmami i narzędziami.

settings-gain-by-band = Pamiętaj wzmocnienie odbiornika SDR dla każdego pasma

settings-gain-by-band-hint =
    Trzymaj osobne wzmocnienie odbiornika dla każdego pasma i przywracaj je, gdy częstotliwość wejdzie w to pasmo. Ustaw raz wzmocnienie dla KF i raz dla 11 m albo UKF; radio podąża za pasmem.
    
    Domyślnie wyłączone. Gdy wyłączone, jedno wzmocnienie obowiązuje wszędzie, dokładnie jak wcześniej. Włączenie zapisuje pasmo, na którym jesteś teraz, więc żadne pasmo nie zostaje bez wartości; pasmo, którego nigdy nie ustawiałeś, zachowuje bieżące wzmocnienie.

settings-callsign-grid-note = Twój znak i lokator, wspólne dla FT8/FT4/FT2, nagłówków obrazów SSTV, trybów cyfrowych CB i dziennika. To tożsamość, która **nadaje** — znak CB, jeśli pracujesz na 11 m, w przeciwnym razie znak krótkofalarski. Czym podpisywany jest **raport odbioru**, zobacz w polu **Zgłaszaj jako (SWL)** na karcie Spoty. Można to też edytować z okna ustawień FT8 / SSTV.

settings-cb-grammar = Gramatyka znaków 11 m / WSJT-CB

settings-cb-wide-calls = SZEROKIE ZNAKI CB — EKSPERYMENTALNE

settings-cb-wide-calls-note = Włącz, jeśli Twoja społeczność 11 m używa grup trzyliterowych albo czterocyfrowych numerów. Dotyczy dekodowania i nadawania w trybach cyfrowych CB. Tak czy inaczej znak 11 m nie może przekroczyć **11 znaków**, łącznie z przyrostkiem — 19DC3733/P się mieści, 19TST1001/QRP nie.

settings-cb-plan-hint = W jakim planie kanałów czytana jest częstotliwość: plany pasma obywatelskiego 11 m oraz plany PMR446 na 446 MHz. Zmieniają się tylko numery kanałów i kanał, na którym otwiera się pasmo — granice pasma zostają, gdzie są, więc przełączenie nigdy nie zmienia tego, co odbiera albo nadaje. Numer kanału jest rysowany na linii strojenia wszędzie tam, gdzie częstotliwość jest na jednym z kanałów planu.

settings-cb-allow-tx = Pozwól nadawać na 11 m (CB)

settings-cb-allow-tx-hint = Blokada pasm amatorskich odmawia nadawania na każdym paśmie, które nie jest przydziałem amatorskim, a 11 m takim nie jest: to osobna służba radiowa z własnymi zasadami i własnym sprzętem z homologacją. Włączenie tego pozwala tam nadawać — i nigdzie indziej; pasma radiofoniczne zostają tylko do odbioru. Za pierwszym razem zostaniesz poproszony o potwierdzenie.

settings-cb-licence-note = CB nie wymaga pozwolenia w wielu krajach, ale nie we wszystkich, a dozwolone kanały, emisje i moc się różnią. Korzystanie z pasma podlega przepisom kraju, w którym jesteś.

settings-cb-call-too-long = ⚠ Za długi dla 11 m — { $len } znaków, a FT8 niesie 11 dla znaku CB *łącznie* z przyrostkiem /P, /MM albo /QRP. Tego znaku aktywacji nie da się wysłać. 19DC3733/P (10) się mieści; 19TST1001/QRP (13) nie.

settings-cb-plan-note = 11 m (CB) to nie wszędzie to samo pasmo. To wybiera, według kanałów którego kraju czytana jest częstotliwość 11 m: { $plan }. Tylko kanały i kanał, na którym otwiera się pasmo — granice pasma zostają szerokie, więc zmiana planu nigdy nie zmienia tego, co odbiera albo nadaje. Dotyczy każdego radia na tej stacji.

settings-cw-enter-mode = Wejdź raz w CW (albo dowolny tryb cyfrowy), żeby wczytać zapisane wartości.

settings-cw-where-from = Skąd:

settings-cw-straight-key-hint = Skrót `CW straight key` (domyślnie spacja) jest odczytywany, gdy KLUCZ w panelu CW jest włączony. Jeden styk, więc to klucz sztorcowy — program dekoduje własne czasy operatora.

settings-cw-speed = Szybkość:

settings-cw-speed-note = długość kropki i kreski kluczownika

settings-cw-key-tx = KLUCZUJ NADAJNIK

settings-cw-key-tx-hint = Wył.: klucz steruje tylko lokalnym trenerem. Wł.: kluczuje radio zwykłą drogą klucza ręcznego, z blokadą pasm i watchdogiem wokół.

settings-cw-key-self-note = Dla radia, które kluczuje się samo, ustaw Ustawienia → Radio → Kluczowanie CW na `Karta dźwiękowa (MCW)`: kluczowanie ręczne jest celowo odrzucane na drodze kluczownika radia.

settings-detachable-windows = Okna odłączane

settings-detachable-windows-note = Wyciągnij panel do osobnego okna systemowego. Zamknięcie okna dokuje go z powrotem.

settings-tool-windows = Okna narzędziowe

settings-tool-windows-note = Panele zamienione na pływające okna. Ich stan otwarcia jest zapamiętywany.

settings-tool-window-scanner = SKANER

settings-tool-window-memories = PAMIĘCI

settings-tool-window-playback = ODTWARZANIE

settings-tool-window-open = Otwarte

settings-tool-window-closed = Zamknięte

settings-detachable-native-only = Okna odłączane działają tylko w programie na komputerze.

settings-psk-reporter-band-hint = Strumień aktywności pasma: stacje słyszane na bieżącym paśmie, rysowane jako kolorowe kropki. Włącza też zapytanie „kto mnie słyszał” za przyciskiem HEARD ME na mapie — również pobierane co godzinę.

settings-psk-upload-hint = Zgłaszaj do pskreporter.info to, co słyszy ta stacja, żeby była tam widoczna jako odbiornik. Używa znaku i lokatora z karty Ogólne albo numeru SWL poniżej, jeśli jest ustawiony.

settings-swl-report-as = Zgłaszaj jako (SWL)

settings-swl-report-as-hint = Własna tożsamość nasłuchowca dla raportów odbioru — zarejestrowany numer SWL, numer klubowy, nazwisko. Gdy jest ustawiona, podpisuje to, co ta stacja *słyszy* (wysyłanie do PSK Reporter i WSPRnet oraz raport odbioru kopiowany z dziennika SWL), zamiast znaku. Zostaw puste, żeby zgłaszać jako znak. Nigdy nie jest nadawana, nigdy nie kluczuje radia i nigdy nie nazywa QSO ani spotera, więc nasłuchowiec bez znaku też może zgłaszać.

settings-wsjtcb-spot-server = Serwer spotów WSJT-CB

settings-wsjtcb-report = Zgłaszaj moje dekodowania 11 m do serwera spotów WSJT-CB

settings-wsjtcb-report-hint = Wysyłaj każdy spot zdekodowany na paśmie 11 m do serwisu spotów społeczności CB (xzgroup.net) — tego samego serwera, do którego może wysyłać własny klient WSJT-CB. Domyślnie wyłączone: to serwis zewnętrzny i nic nie jest wysyłane, dopóki o to nie poprosisz. Twój znak jest spoterem; PSK Reporter to osobny przełącznik powyżej.

settings-eqsl-qth-hint = Do którego profilu QTH trafia wysyłka — potrzebne tylko wtedy, gdy konto ma więcej niż jeden, w przeciwnym razie zostaw puste.

settings-log11dx-api-url = URL API

settings-log11dx-api-token = Token API

settings-log11dx-note = Oba pochodzą ze strony Twojego profilu LOG11DX. Jego własny most WSJT-X nie jest potrzebny: sdroxide loguje QSO i wysyła je prosto tam. Strona maskuje token, więc skopiuj go przy generowaniu — jest przechowywany w net.json jak inne dane logowania.

settings-pan-attached-note =
    Jego widmo, wodospad i wszystko z nich odczytywane jest na karcie tamtego radia, dlatego nie ma własnych. Ustawienia interfejsu powyżej nadal należą do tego radia i nadal obowiązują — po ich zmianie naciśnij Zastosuj / połącz ponownie, a oba radia wrócą razem.
    
    Żeby znów używać go samodzielnie, wyczyść pole Odbiornik panadaptera na stronie tamtego radia.

settings-pan-source-hint =
    Które radio odbiera dla tego. Znika z paska kart, gdy jest pożyczone — jego odbiornik SDR należy do silnika tego radia — i wraca od razu, gdy to zostanie ustawione na Brak.
    
    Działa po Zastosuj.

settings-pan-offset-hint =
    Jak wysoko nad częstotliwością tego radia jest odbiornik, w hercach. 0 dla odbiornika na tej samej antenie; częstotliwość pośrednia dla odczepu p.cz. — 9000000 dla p.cz. 9 MHz, 70455000 dla 70,455 MHz.
    
    To nie jest pole Konwerter powyżej, które przestraja radio, ani przesunięcie środka I/Q z karty CAT, które dotyczy własnej karty dźwiękowej tego radia. Nic wpisanego tutaj nie jest nigdy wysyłane do żadnego z radiów.
    
    Działa po Zastosuj.

settings-cw-device = Urządzenie:

settings-cw-device-none = (nie znaleziono)

settings-cw-device-auto = auto (pierwsze z „key” w nazwie)

settings-cw-reverse-hint = Zamień kropkę i kreskę, jak przełącznik w samym manipulatorze.

settings-cw-key-type = Typ klucza:

settings-cw-key-straight = SZTORCOWY

settings-cw-key-iambic-a = JAMBICZNY A

settings-cw-key-iambic-b = JAMBICZNY B

settings-cw-usb-note = Działa kluczownik, który zgłasza swoje dwa styki (często jako przyciski myszy); taki, który sam robi kluczowanie jambiczne i wysyła gotowe naciśnięcia, nie działa. Gdy klucz jest uzbrojony, urządzenie jest przejmowane na wyłączność, więc jego styki nie klikają w innych oknach.

settings-cw-usb-linux = Manipulator USB wymaga pulpitu Linuksa.

settings-smeter-zero = 0 (jak zmierzone)

settings-smeter-cal-hint =
    Poprawia S-metr tego radia, gdy pokazuje za wysoko albo za nisko, w jednostkach S po 6 dB.
    
    Wartość ujemna obniża odczyt — dla miernika, który pokazuje za dużo, szum na S5 tam, gdzie powinien być S2. Dodatnia go podnosi. 0 to miernik tak, jak mierzy.
    
    Zmienia się tylko odczyt: wskazówka, liczby S i dBm, poziom, od którego zaczyna się raport odbioru, oraz wypowiadany S-metr. Sygnał, blokada szumów, nagrywanie i dekodery nie są ruszane.
    
    Zapisywane z tym radiem na komputerze, do którego jest podłączone, i działa od razu.

settings-rbn-n = Reverse Beacon Network { $n }

settings-rbn-same-feed = Reverse Beacon Network 1 i 2 używają obie { $host }:{ $port } — każdy spot przyjdzie dwa razy. Daj im różne porty (7000 CW/RTTY, 7001 FT8/FT4) albo wyłącz jedną.

settings-remote-tab-note =
    Stacja pojawia się jako karta obok radiów już tu otwartych, a pasek kart u góry okna przełącza między nimi (⊞ stawia dwie obok siebie). Zamknij ją z listy u góry karty Radio — to rozłącza; nic na serwerze się nie zmienia.
    
    Jeśli serwer prosi o nazwę użytkownika i hasło, jego ekran logowania pojawi się w nowej karcie. Zwykłe połączenie ws:// nie szyfruje niczego z tego, więc przez otwarty internet puść je przez VPN albo tunel SSH, albo postaw HTTPS przed serwerem i zaznacz Bezpieczne powyżej.

settings-cw-source-keyboard = KLAWIATURA

settings-cw-source-usb = MANIPULATOR USB

antenna-feed-z0 = Z0 zasilania:

antenna-feed-z0-hint = Impedancja linii zasilającej/systemu dla SWR (typowo 50 Ω)

antenna-height-label = Wysokość:

antenna-height-hint = Wysokość punktu zasilania/anteny nad ziemią (wpływa na kąt startu/charakterystykę)

antenna-m-agl = m n.p.g.

antenna-apply = Zastosuj

antenna-apply-hint = Uruchom solver metody momentów na gotowych ustawieniach.

antenna-yagi-optimizer = Optymalizator Yagi

antenna-stack = Zestaw:

antenna-objective = Cel:

antenna-optimize = Optymalizuj

antenna-swr-value = SWR { $v }

antenna-swr-ref = SWR { $v } ({ $z }Ω)

antenna-radiation-pattern = Charakterystyka promieniowania

antenna-view = Widok

antenna-view-front = Przód

antenna-view-side = Bok

antenna-view-top = Góra

antenna-3d-hint = 3D: przeciągnij, żeby obrócić • kolor = natężenie pola

antenna-yagi-x = Yagi ×{ $n }

settings-tool-window-session-qsos = QSO SESJI

sessionqso-time = Czas

sessionqso-call = Znak

sessionqso-grid = Lokator

sessionqso-band = Pasmo

sessionqso-mode = Tryb

sessionqso-rst-s = RST N

sessionqso-rst-r = RST O

sessionqso-country = Kraj

sessionqso-dist = Odl.

sessionqso-final = Ostatnia

sessionqso-count = QSO w tej sesji: { $n }

sessionqso-include-cw = Uwzględnij CW

decodes-live-log = LOG NA ŻYWO

schedule-colour-all = Kolor

schedule-colour-all-hint = Kolor opisu na wodospadzie dla każdej stacji — zastępuje kolory wybrane dla poszczególnych stacji

schedule-colour-station-hint = Kolor opisu tej stacji na wodospadzie

schedule-colour-reset = DOMYŚLNY

schedule-colour-reset-hint = Powrót do standardowego koloru dla każdej stacji, z zapomnieniem wybranych

settings-language = Język

settings-language-note = Język, w którym rysowany jest interfejs. Domyślny systemu podąża za systemem operacyjnym; wybierz inny, żeby go nadpisać. Wybór jest zapisywany i zapamiętywany.

aprs-all-chip = WSZYSTKIE

aprs-all-chip-hint = Zapalone: każda wiadomość usłyszana na kanale, do kogokolwiek jest. Wyłączone: tylko do Ciebie albo od Ciebie oraz biuletyny.

aprs-composer-hidden-swl = Wysyłanie jest ukryte: włączony jest tryb SWL / nasłuchu. Wyłącz go, żeby napisać i wysłać wiadomość.

aprs-compose-count-hint = Użyte znaki z 67, które może nieść wiadomość APRS.

adsbmap-surface-asphalt = asfalt

adsbmap-surface-concrete = beton

adsbmap-surface-grass = trawa

adsbmap-surface-gravel = żwir

adsbmap-surface-dirt = grunt

adsbmap-surface-water = woda

adsbmap-airport-runway-lit = oświetlona

adsbmap-airport-more = +{ $n } więcej

adsbmap-airport-freq-head = Częstotliwości, MHz

adsbmap-airport-data-date = dane pasów i częstotliwości z { $date }

aircraft-online-switch = Online

aircraft-online-switch-on-hover = Online: typ, przewoźnik, trasa i zdjęcie pochodzą z adsbdb i Planespotters, zdjęcia lotnisk z Wikipedii, a czas lokalny i temperatura lotniska z Open-Meteo (wysyłana jest tylko pozycja lotniska) — pyta o nie za Ciebie Twoja stacja. Kliknij, żeby wyłączyć; stacja zapamiętuje wybór. Nic innego nie opuszcza stacji.

aircraft-online-switch-off-hover = Offline: nic nie opuszcza stacji. Kliknij, żeby włączyć typ, przewoźnika, trasę i zdjęcie (adsbdb i Planespotters), zdjęcia lotnisk (Wikipedia) i pogodę na lotniskach (Open-Meteo).

aircraft-switch-held = operator stacji trzyma to przez SDROXIDE_AIRCRAFT_ONLINE

adsbmap-airport-photo-credit = Zdjęcie: Wikipedia

adsbmap-airport-local-time = Czas lokalny { $time } ({ $zone })

adsbmap-airport-temperature = Temperatura { $temp }

adsbmap-airport-weather-credit = Pogoda: Open-Meteo.com

adsbmap-airport-utc-wait = UTC { $time } (czas lokalny: wczytuję…)

adsbmap-airport-utc-offline = UTC { $time } (czas lokalny: offline)

schedule-listen = SŁUCHAJ

schedule-listen-hint = Dostrój odbiornik na tę stację

schedule-sort = Sortuj

schedule-sort-asc = Rosnąco

schedule-sort-desc = Malejąco

schedule-col-freq = Częst.

schedule-col-band = Pasmo

schedule-col-name = Nazwa

schedule-col-lang = Język

schedule-col-target = Obszar

schedule-col-site = Nadajnik

schedule-col-local = Lokalny

backend-timeshift = Odtwarzanie bufora I/Q (przesunięcie czasu)

aircraft-hover-lookup-retry = brak odpowiedzi — ponowna próba za { $s } s

adsbmap-airport-navaids-head = Pomoce radiowe na lotnisku

adsbmap-airport-no-freq = Dla tego lotniska nie opublikowano częstotliwości

wefax-schedule = ROZKŁAD

wefax-schedule-hint = Otwiera w przeglądarce rozkład publikowany przez { $station }: mapy i godziny UTC.

settings-dyndns = DYNAMICZNY DNS

settings-dyndns-hint = Adres aktualizacji u dostawcy, razem z tokenem i całą resztą. Zostaw puste, żeby to było wyłączone: nic nie jest wysyłane, a program zostaje, jaki jest. Adres jest tajny i nigdy nie trafia do logu.

settings-dyndns-address = Adres

settings-dyndns-every = Co

settings-dyndns-last = Ostatnia aktualizacja { $when }: { $answer }

settings-dyndns-off = Wył. — nie ustawiono adresu, nic nie jest wysyłane.

settings-dyndns-waiting = Czekam na pierwszą odpowiedź…

settings-dyndns-token-note = Adres zawiera Twój token: jest przechowywany jawnie w net.json i trafia do każdego ekranu połączonego z tą stacją. Nigdy nie jest zapisywany w logu.

publicsdr-mine = MOJE

publicsdr-mine-hint = Tylko odbiorniki, którym dałeś gwiazdkę

publicsdr-mine-empty = Jeszcze nic z gwiazdką — ☆ w wierszu trzyma tutaj ten odbiornik.

publicsdr-star-receiver = Trzymaj ten odbiornik w MOJE

publicsdr-unstar-receiver = Usuń ten odbiornik z MOJE

settings-controls-cw-keeps-the-fine-grid = Kliknięcia w CW trafiają w siatkę 10 Hz niezależnie od tego, co tu ustawisz: sygnał CW jest węższy niż to, w co trafia siatka zrobiona pod fonię.

settings-servers-decoded-cw-udp = Zdekodowane CW przez UDP

settings-servers-decoded-cw-udp-host-hint = 127.0.0.1 dociera do programów na tym komputerze; adres w sieci lokalnej albo adres rozgłoszeniowy tej podsieci dociera do innych.

settings-servers-decoded-cw-udp-port-hint = domyślnie 9998

navtex-copies = dobre: { $direct } · naprawione: { $repaired } · utracone: { $lost }

aircraft-label-selected-altitude = Wybrana wysokość

aircraft-label-selected-heading = Wybrany kierunek

aircraft-label-qnh = QNH

aircraft-label-airspeed = Prędkość powietrzna

aircraft-label-heading = Kierunek

aircraft-label-autopilot = Autopilot

aircraft-label-adsb-version = Wersja ADS-B

aircraft-label-accuracy = Dokładność

aircraft-autopilot-off = żaden tryb nie jest włączony

aircraft-track-kml = Zapisz trasę (KML)

aircraft-track-kml-hover = Zapisz pozycje zachowane przez stację dla tego samolotu jako trasę KML dla Google Earth, z czasem i wysokością. Długa cisza przerywa linię.

aircraft-track-kml-saved = Zapisano { $name }.

sondemap-no-sonde-yet = Jeszcze nie słychać radiosond

aircraft-mode-sonde-hover = Radiosondy (RS41, 400–406 MHz) — balony meteorologiczne, z trasą lotu

sonde-decoding = DEKODOWANIE

sonde-decoding-off = DEKODER WYŁ.

sonde-count = Sondy: { $n }

sonde-frames = Ramki: { $n }

sonde-channel = Kanał

sonde-channel-hover = Częstotliwość sond, na której słuchać (400–406 MHz). Radio też jest tam strojone, więc kanał mieści się w oknie.

sonde-off-note = Dekoder radiosond jest wyłączony. Naciśnij SONDA, żeby go uruchomić.

sonde-col-serial = Sonda

sonde-col-alt = Wysokość

sonde-col-climb = Wznoszenie

sonde-col-speed = Prędkość

sonde-col-battery = Bateria

sonde-col-heard = Odebrano

sonde-scan = Skan

sonde-scan-hover = Szukaj sond w całym oknie próbek i dekoduj do czterech naraz, zamiast słuchać na jednym kanale. Okno musi je obejmować: pole kanału ustawia radio na środku.

sonde-online = Online (SondeHub)

sonde-online-hover = Pokazuj też sondy, które słyszały inne stacje, z publicznej listy SondeHub. Tylko odczyt: wysyłany jest Twój lokator zaokrąglony do 0,1° i promień 400 km; nic nie jest wysyłane z Twoich danych. Wyłączone, dopóki tego nie włączysz.

sonde-online-count = online: { $n }

sonde-online-no-grid = Ustaw swój lokator w ustawieniach trybów cyfrowych, żeby widzieć sondy online.

sonde-online-failed = SondeHub nie odpowiedział.

sonde-export = Eksportuj lot

sonde-export-kml-hover = Zapisz lot tej sondy jako trasę KML (Google Earth): czas, długość, szerokość, wysokość w metrach

sonde-export-csv-hover = Zapisz lot tej sondy jako tabelę CSV do arkusza: czas, szerokość, długość, wysokość w metrach

sonde-export-none = Dla tej sondy nie zachowano jeszcze pozycji.

sonde-col-temp = Temp.

sonde-col-humidity = Wilgotność

sonde-col-pressure = Ciśnienie

settings-net-broadcast-import-needs-station = Połącz się ze stacją, żeby importować.

sonde-online-why-signin = Stacja wymaga najpierw zalogowania.

sonde-online-why-busy = Stacja już pyta SondeHub tak często, jak może. Spróbuj ponownie za minutę.

sonde-online-why-upstream = Stacja nie mogła połączyć się z SondeHub.

sonde-online-why-unreadable = Odpowiedź nie była listą sond.

sonde-online-why-no-station = Nie ma stacji do zapytania, a ta strona sama nie może połączyć się z SondeHub.

sonde-online-why-http = Odpowiedź: HTTP { $n }.

sonde-card-source = Źródło

sonde-card-source-radio = To radio

sonde-card-source-hub = SondeHub (słyszana przez inną stację)

sonde-card-model = Model

sonde-card-maker = Producent

sonde-card-variant = Wariant

sonde-card-position = Pozycja

sonde-card-from-you = Od Ciebie

sonde-card-heading = Kierunek

sonde-card-satellites = Satelity

sonde-card-snr = Stosunek sygnału do szumu

sonde-card-station = Słyszana przez

sonde-card-station-position = Pozycja stacji

sonde-card-antenna = Antena

sonde-card-software = Oprogramowanie

sonde-card-frames = Odebrane ramki

sonde-card-open = Otwórz na { $site }

sonde-card-close = Zamknij

aircraft-mode-vor-hover = Czytaj radiolatarnię VOR, na którą nastrojone jest radio: jej radial i identyfikator Morse’a

vor-audio-front = Ten odbiornik oddaje zdemodulowany dźwięk; odczyt VOR wymaga surowego strumienia I/Q.

vor-outside-window = Nastrojony kanał jest poza zakresem, który daje odbiornik. Ustaw odbiornik na nim.

vor-not-in-band = Dostrój radiolatarnię VOR (108,00–117,95 MHz), żeby odczytać jej radial.

vor-locked = ZSYNCHRONIZOWANY

vor-no-lock = BRAK SYNCHR.

vor-no-lock-hover = Brakuje zmiennego sygnału 30 Hz albo wzorca 9960 Hz, albo są za słabe. Lokalizator ILS na tym paśmie nigdy się nie synchronizuje.

vor-ident-heard = Usłyszany identyfikator: { $ident }

vor-ident-waiting = Czekam na identyfikator (nadawany mniej więcej co 10 s)…

vor-charted = Na mapie: { $ident } — { $name }

vor-var-depth = AM 30 Hz: { $pct } % nośnej

vor-ref-depth = FM 9960 Hz: { $pct } % nośnej, dewiacja ±{ $dev } Hz

vor-caveat = Radial to namiar odbiornika od radiolatarni, względem jej własnej północy magnetycznej. Nie do nawigacji.

vor-nearby = VOR-y najbliżej Twojej stacji

vor-no-grid = Wpisz swój lokator w ustawieniach trybów cyfrowych, żeby wypisać najbliższe VOR-y.

vor-tune-hover = Dostrój ten VOR w AM
