# App Store listing — Pauseo 1.0.0

> **Wersja:** 2026-11-30 · **Status:** szkic do wklejenia w ASC, zatwierdza founder.
> Listing to artefakt wersjonowany razem z produktem (lekcja B3 z WowCow). Każda zmiana w ASC = zmiana w tym pliku.
> Źródła decyzji: `docs/Research_Potrzeb_2026-11.md`, ADR-016, ADR-017, claims policy w `docs/Privacy_Safety.md`.

## Zasady (sprawdzić przed każdą zmianą)

- Bez obietnic skuteczności („rzucisz”, „skuteczne”, „oparte na dowodach”, „klinicznie”).
- Bez liczb zdrowotnych, bez fear appeals, bez nazw i znaków towarowych konkurencji (także w słowach kluczowych).
- Tylko funkcje, które są w buildzie 1.0.0 (2).
- Słowa kluczowe: nie powtarzać słów z nazwy i podtytułu (Apple łączy je w wyszukiwaniu), bez spacji po przecinkach.

## Język główny

**Rekomendacja: Primary Language = English (U.S.), z pełną lokalizacją Polish.** [DO WERYFIKACJI: czy ASC pozwala zmienić Primary Language w App Information przed pierwszą publikacją]

- Użytkownik w Polsce z polskim telefonem widzi listing PL, niezależnie od języka głównego.
- Język główny to fallback dla krajów bez lokalizacji. Przy PL jako głównym Niemiec czy Włoch zobaczyłby listing po polsku, a przy EN po angielsku.
- Rynek i marketing pozostają PL-first (ADR-016, B8). Zmiana dotyczy tylko fallbacku w sklepie, nie fokusu działań.

## Polski (Polish)

| Pole | Limit | Treść | Znaki |
|---|---|---|---|
| Name (App Information) | 30 | Pauseo: rzuć palenie i vape | 27 |
| Subtitle (App Information) | 30 | Pomoc, gdy chce Ci się zapalić | 30 |
| Keywords | 100 | rzucanie,rzucić,papierosy,e-papieros,nikotyna,głód,nałóg,uzależnienie,saszetki,snus,craving,ochota | 98 |
| Promotional Text | 170 | Gdy przychodzi ochota zapalić: jedno dotknięcie i 2 minuty z krótkimi podpowiedziami. Wpadka niczego nie zeruje. Bez konta, bez reklam, za darmo. | 145 |
| Support URL | — | https://pauseo.app/support | |
| Marketing URL | — | https://pauseo.app | |
| Privacy Policy URL (App Privacy) | — | https://pauseo.app/privacy | |

**Description (PL):**

```
Gdy chce Ci się zapalić, otwórz Pauseo. Jedno dotknięcie i przejdziemy razem przez najbliższe minuty.

Pauseo pomaga w tej konkretnej chwili, a nie tylko liczy dni.

JAK TO DZIAŁA
• Na starcie jeden przycisk: „Mam craving teraz”.
• Krótkie zatrzymanie i jedna mała akcja, np. szklanka wody, 5 spokojnych oddechów albo zajęcie czymś rąk.
• Jeśli chcesz, 2 minuty z krótkimi podpowiedziami co 10 sekund.
• Na końcu jedno pytanie: co uruchomiło tę ochotę? Możesz je pominąć.

WPADKA NICZEGO NIE ZERUJE
To był slip, nie porażka. Pauseo nie kasuje postępów i nie każe zaczynać od zera. Zapisujesz, co uruchomiło wpadkę, i wracasz, kiedy chcesz. Licznik przetrwanych cravingów nigdy nie spada.

PRYWATNIE
• Bez konta i bez logowania.
• Twoje dane zostają w telefonie.
• Bez reklam i bez analityki. Wszystko usuniesz jednym przyciskiem.

DLA KOGO
Dla osób, które rzucają albo ograniczają papierosy, e-papierosy lub inne produkty z nikotyną.

WAŻNE
Pauseo nie jest poradą medyczną. W sprawie leków, nikotynowej terapii zastępczej lub zdrowia porozmawiaj z lekarzem albo farmaceutą.
```

## English (U.S.)

| Pole | Limit | Treść | Znaki |
|---|---|---|---|
| Name | 30 | Pauseo: Quit Smoking & Vaping | 29 |
| Subtitle | 30 | Support when a craving hits | 27 |
| Keywords | 100 | stop,cigarettes,nicotine,urge,pouches,snus,addiction,habit,trigger,slip,relapse,ecig,cessation | 94 |
| Promotional Text | 170 | When the urge to smoke or vape hits: one tap and 2 minutes of short prompts. A slip doesn't reset anything. No account, no ads, free. | 133 |
| Support URL | — | https://pauseo.app/en/support | |
| Marketing URL | — | https://pauseo.app/en | |
| Privacy Policy URL | — | https://pauseo.app/en/privacy | |

**Description (EN):**

```
When you want to smoke or vape, open Pauseo. One tap, and we'll get through the next few minutes together.

Pauseo helps in that exact moment, not just by counting days.

HOW IT WORKS
• One button to start: "I'm having a craving".
• A short pause and one small action, like a glass of water, 5 calm breaths or keeping your hands busy.
• If you want, 2 minutes with a short prompt every 10 seconds.
• One question at the end: what set off this urge? You can skip it.

A SLIP DOESN'T RESET ANYTHING
It was a slip, not a failure. Pauseo doesn't wipe your progress or make you start over. Note what set it off and come back whenever you want. Your count of cravings you've got through never goes down.

PRIVATE
• No account, no sign-in.
• Your data stays on your phone.
• No ads, no analytics. Delete everything with one button.

WHO IT'S FOR
People quitting or cutting down on cigarettes, vapes or other nicotine products.

IMPORTANT
Pauseo is not medical advice. For medication, nicotine replacement therapy or health questions, talk to a doctor or pharmacist.
```

Napisy przycisków sprawdzone w `Pauseo/Home` i `Localizable.xcstrings` (2026-11-30): „Mam craving teraz” / „I'm having a craving”, „I've had a slip”, „Privacy and data”.

## Wspólne pola wersji

- **Version:** 1.0.0
- **Copyright:** 2026 Przemysław Pietruszewski
- **Build:** 1.0.0 (2)
- **Sign-in required:** odznaczone
- **App Store Version Release:** Manually release this version (ustawione 30.11; alternatywa: „no earlier than” 18.12)
- **Pricing and Availability:** Free, 174 kraje bez Chin kontynentalnych, Mac i Vision Pro wyłączone
- **App Compliance:** „not a regulated medical device” (wszystkie kraje). Brak danych dla Chin jest bez znaczenia, bo aplikacja nie jest tam dostępna
- **Kategoria:** Health & Fitness, druga Lifestyle. Content Rights: brak treści stron trzecich

**Notes dla App Review (EN):**

```
Pauseo works fully offline and requires no account or sign-in. All data is stored locally on the device; the app makes no network requests and contains no analytics or third-party SDKs.

How to test: on the Home screen tap "I'm having a craving" to start the craving flow (short pause, one small action, optional 2-minute round with a prompt every 10 seconds, outcome, optional trigger question). "I've had a slip" records a slip without any penalty. "Privacy and data" shows what is stored and lets you delete all local data.

The app offers general behavioral support only. It gives no medical advice and no medication or nicotine replacement dosing.
```

## Age Ratings (kwestionariusz)

- Krok 1, In-App Controls i Capabilities: wszystko **No**.
- Mature Themes → „Alcohol, Tobacco, or Drug Use or References”: **Infrequent** (aplikacja mówi o nikotynie w kontekście rzucania, nie pokazuje używania). [DO WERYFIKACJI: dokładne nazwy poziomów w formularzu]
- Medical or Wellness → „Medical or Treatment Information”: **No** (brak informacji o leczeniu i dawkach). „Health or Wellness Topics”: **Yes**.
- Pozostałe (Sexuality, Violence, Chance-Based, Horror, Profanity): **No/None**.

## Pricing and Availability

- Cena: Free.
- Dostępność: wszystkie kraje **bez Chin kontynentalnych** (wymagania Security Assessment i AIGC dla CN; zgodnie z planem).

## Zrzuty ekranu (zrobione 2026-11-30, build 1.0.0 (2))

Wgrane do ASC: Required → „iPhone with Dynamic Island (medium display)”, 1206×2622, PL i EN po 6 sztuk. Pliki: `docs/assets/appstore/final-pl-6.3/`, `final-en-6.3/`.

| # | Ekran | PL | EN |
|---|---|---|---|
| 1 | runda 2 min (koło + karta) | Chce Ci się zapalić? Przejdźmy przez te 2 minuty. | Want to smoke? Let's get through 2 minutes. |
| 2 | ekran po slipie | Wpadka niczego nie zeruje. | A slip doesn't reset anything. |
| 3 | lista małych akcji | Jedna mała akcja zamiast walki. | One small action instead of a fight. |
| 4 | pytanie o wyzwalacz | Jedno pytanie: co to uruchomiło? | One question: what set it off? |
| 5 | ekran końcowy (✓ + licznik) | Każdy przetrwany craving się liczy. | Every craving you get through counts. |
| 6 | Prywatność i dane | Bez konta. Dane zostają w telefonie. | No account. Your data stays on your phone. |

**Jak odtworzyć po zmianie UI:** symulator iPhone 17 Pro Max (1320×2868), `xcrun simctl status_bar <id> override --time 9:41 --batteryState discharging --batteryLevel 100 --wifiBars 3 --cellularBars 4`, język przez `xcrun simctl launch <id> app.pauseo -AppleLanguages "(pl)"`, zrzuty ⌘S do `~/Desktop/pauseo-screens/raw-pl|raw-en/` z nazwami jak w skrypcie, potem `python3 docs/assets/appstore/compose.py pl|en` i `sips -z 2622 1206`. Licznik na zrzucie 5 musi pochodzić z realnego przejścia flow, nie z ręcznej edycji.

Nie wgrywać do sekcji „Home Button” (750×1334), bo ASC odrzuci pliki.
