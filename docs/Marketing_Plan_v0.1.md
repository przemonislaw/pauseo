# Marketing Plan v0.1: krótkie wideo i content-kit

> **Data:** 2026-12-02 · **Okres:** 03.12.2026 → 31.01.2027 (premiera, szczyt 1–15.01, bramka 31.01).
> **Źródła:** `docs/PAUSEO_GROWTH_BRIEF.md` (B1, B6, B7, B14, sekcje 6 i 8), ADR-014, ADR-017, ADR-018, claims policy w `docs/Privacy_Safety.md`, `docs/Launch_Plan_v0.1.md` (sekcja E).
> To jest lista zadań marketingowych. Decyzje zostają w ADR i w briefie.

## Decyzje foundera (2026-12-02)

1. **Bramka automatyzacji:** nagranie i publikacja zostają ręczne, dopóki format nie przejdzie bramki (sekcja E). Automatyzujemy wszystko pomiędzy: scenariusz, napisy, montaż, opisy, kontrolę claims.
2. **Reużywalność:** globalny skill `content-kit` (`~/.claude/skills/`) + plik `marketing/brief.md` w każdym projekcie. Bez serwerów, Lambdy i tokenów.
3. **Platformy:** jeden format, **ten sam plik ręcznie na IG Reels, TikTok i YouTube Shorts**. FB: tylko rezerwacja nazwy. Konto główne do odpowiadania na komentarze i pomiaru: IG.
   - Zmiana wobec „jedno konto aktywne” (Next_Session_Prompt, Launch Plan E): nadal **jeden eksperyment** (format wideo), ale trzy miejsca publikacji. Koszt dodatkowy: ok. 5 min na rolkę. Zasada B7 zostaje: bez osobnych treści i strategii na każdą platformę.
4. **TikTok:** konto osobiste/twórcy wystarcza do ręcznej publikacji. Content Posting API (2× odrzucone w WowCow, 04.2026) nie jest potrzebne przed bramką. Po bramce publikacja przez gotowe narzędzie z zatwierdzonym API, nie przez własną integrację.

## Rozstrzygnięte 2026-12-02

- **ADR-018 zaktualizowany:** historia osobista w wersji opublikowanej na stronie jest dozwolona w wideo; nadal bez deklaracji skuteczności. Rolka 3 odblokowana.
- **Kryterium porzucenia:** obowiązuje „po 6 rolkach <1000 wyświetleń średnio i 0 pobrań z Web Referrer” (sekcja F). Brief 6.1 i Launch Plan E zaktualizowane.
- **Plan zaakceptowany przez foundera.**

## A. Przygotowanie (03–14.12)

- [ ] Rezerwacja nazw (10 min): IG, TikTok, YouTube, FB. Ta sama nazwa wszędzie [DO WERYFIKACJI: dostępność `pauseo.app` / `pauseoapp`]. Bio: jedno zdanie + `pauseo.app`.
- [ ] IG: konto profesjonalne (twórca), żeby mieć statystyki. TikTok: konto osobiste lub twórcy. YouTube: kanał marki „Pauseo”.
- [ ] Link w bio: `pauseo.app` (strona ma Smart App Banner po premierze). Linki App Store z `ct=` dopiero, gdy będzie provider token z ASC [DO WERYFIKACJI: generator kampanii w App Analytics].
- [x] Skill `content-kit` (globalny, `~/.claude/skills/content-kit/`: SKILL.md, szablon briefu, skrypty normalize/concat/captions/burn_captions/check_env) + `marketing/brief.md`, `marketing/log.md`, `marketing/reels/rolka-1/script.md` (2026-12-02). Pliki wideo w `.gitignore`.
- [ ] Jednorazowo na Macu (za zgodą foundera): `brew install ffmpeg whisper-cpp` + model `ggml-medium.bin` (~1,5 GB, polecenie wypisuje `check_env.sh`). Uwaga: Homebrew jest w `/usr/local` (wersja Intel pod Rosettą na M1), więc transkrypcja będzie wolniejsza, ale wystarczy.
- [ ] Test end-to-end na rolce 1 (nagranie foundera → montaż → napisy → opisy → kontrola claims).
- [ ] Nagranie rolek 1–3 w jednej sesji (ok. 1 h): twarz + nagranie ekranu z TestFlight lub wersji z App Store.

## B. Pipeline jednej rolki (cel: ≤30 min pracy foundera)

| # | Krok | Kto | Narzędzie | Czas foundera |
|---|---|---|---|---|
| 1 | Scenariusz: hook (1 s), demo, CTA; tekst mówiony językiem foundera | Claude → founder poprawia | skill `content-kit` | 5 min |
| 2 | Nagranie: twarz (pion, 9:16) + nagranie ekranu iPhone'a | founder | telefon | 10 min |
| 3 | Montaż: cięcia, przyspieszenie 2-minutowej rundy, napisy wypalone w obrazie | Claude lokalnie | `ffmpeg` + transkrypcja lokalna [DO WERYFIKACJI: Whisper na Macu]; zapasowo CapCut ręcznie | 0–5 min (akceptacja) |
| 4 | Kontrola claims: brak obietnic skuteczności, liczb zdrowotnych, nazw konkurencji, papierosa w kadrze | Claude (lista zakazanych sformułowań) + founder | skill | 1 min |
| 5 | Opisy: IG, TikTok (język neutralny, brief: ryzyko ograniczenia zasięgu), tytuł YT Shorts, hashtagi | Claude | skill | 1 min |
| 6 | Publikacja ręczna: IG → TikTok → YT Shorts (ten sam plik) | founder | aplikacje | 5 min |
| 7 | Wpis w dzienniku publikacji (data, rolka, hook, link) | founder | `marketing/log.md` lub notatka | 1 min |

Pliki wideo nie trafiają do repo (rozmiar). Repo trzyma scenariusze, opisy i dziennik.

## C. Kalendarz (15.12 → 15.01)

> **2026-12-27:** od 29.12 obowiązuje kalendarz z sekcji I / I-PL (sprint noworoczny).

| Tydzień | Publikacje | Uwagi |
|---|---|---|
| 15–21.12 | rolka 1, rolka 2 | jeśli aplikacja nie jest jeszcze w App Store: CTA „link w bio” prowadzi na stronę |
| 22–28.12 | rolka 3 | okres świąteczny, niski nakład |
| 29.12–04.01 | 3 rolki | 01.01 noworoczny Promotional Text w ASC (bez review) |
| 05–11.01 | 3 rolki | szczyt popytu (Trends: styczeń) |
| 12–15.01 | 1–2 rolki | koniec okna, raport |

Budżet: 5–6 h/tydz. Cięcia w kolejności: PR, liczba rolek (3 → 2 tygodniowo), nigdy listing.

## D. Pomiar (co poniedziałek, 15 min, ręcznie)

| Metryka | Źródło | Typ |
|---|---|---|
| Wyświetlenia na rolkę, średni czas oglądania, % obejrzeń po 3 s (hook) | IG Insights, TikTok Analytics, YT Studio | kompletne per platforma |
| Wejścia na stronę | brak analityki na stronie (decyzja RODO) | niedostępne |
| Pobrania z Web Referrer / App Referrer | ASC → App Analytics → Sources | kompletne dla pobrań, z opóźnieniem |
| Komentarze „jak się nazywa ta apka?” | ręcznie | jakościowe |

Raport tygodniowy: okres, liczba rolek, metryki per platforma, wniosek (1 zdanie), decyzja (kontynuuj / zmień hook / zmień format).

**Heartbeat (lekcja B14):** w każdy poniedziałek sprawdzić, czy zaplanowane rolki faktycznie się ukazały na każdej platformie.

## E. Bramka automatyzacji publikacji

Automatyczną publikację włączamy dopiero, gdy **oba** warunki są spełnione:
1. ≥6 opublikowanych rolek w jednym formacie.
2. Średnio ≥1000 wyświetleń na rolkę na co najmniej jednej platformie **albo** pobrania z Web Referrer w ASC > 0 w tygodniach publikacji.

Wtedy:
- [ ] Porównać 2–3 narzędzia do planowania publikacji na IG, TikTok i YT Shorts z zatwierdzonym API (np. Buffer, Metricool) [DO WERYFIKACJI: ceny, limity darmowych planów, obsługa Reels/Shorts, RODO].
- [ ] Bez własnych integracji API (B1, B6, odrzucenia TikTok).
- [ ] Heartbeat: tygodniowe sprawdzenie, alarm czytany przez foundera.

## F. Kryteria porzucenia

- Po 6 rolkach <1000 wyświetleń średnio na każdej platformie **i** 0 pobrań z Web Referrer → zmiana formatu (inny hook, inna długość, więcej historii foundera).
- Pipeline zajmuje founderowi >45 min na rolkę przez 2 tygodnie → upraszczamy (mniej montażu, CapCut zamiast automatu).
- Platforma z zasięgiem <10% pozostałych po 6 rolkach → przestajemy na nią wrzucać.

## G. Reużywalny content-kit (inne projekty)

- Skill `~/.claude/skills/content-kit/`: wejście = `marketing/brief.md` projektu + temat; wyjście = scenariusz, napisy, opisy per platforma, checklista claims, wpis w dzienniku.
- `marketing/brief.md` (szablon): produkt w 2 zdaniach, odbiorca, ton, 3 komunikaty, zakazane obietnice i słowa, platformy, link docelowy, kryteria porzucenia.
- Działa w Claude Code; w claude.ai jako wgrany skill, z briefem wklejonym do Project knowledge.

## H. Szkielet 3 rolek (15–25 s, pion 9:16)

Zasady: twarz w pierwszej sekundzie, bez papierosa i e-papierosa w kadrze, bez straszenia, bez „rzuciłem dzięki tej aplikacji”, bez liczb zdrowotnych. Tekst mówiony to propozycja, founder mówi po swojemu.

### Rolka 1: „Masz kilka minut do przeczekania” (demo)
| Czas | Obraz | Mowa / tekst na ekranie |
|---|---|---|
| 0–1 s | twarz, zbliżenie | „Chce Ci się zapalić? To potrwa kilka minut.” |
| 1–4 s | twarz | „Nie musisz teraz decydować o całym dniu. Tylko o tych minutach.” |
| 4–16 s | ekran: „Mam craving teraz” → mała akcja → koło 2 minut (przyspieszone) | napis: „jedno dotknięcie · jedna mała akcja · 2 minuty” |
| 16–20 s | ekran końcowy z ✓ | „Pauseo. Za darmo, bez konta.” · napis: „link w bio” |

### Rolka 2: „Wpadka niczego nie zeruje”
| Czas | Obraz | Mowa / tekst na ekranie |
|---|---|---|
| 0–1 s | twarz | „Zapaliłeś po tygodniu przerwy?” |
| 1–5 s | twarz | „Większość aplikacji wyzeruje Ci licznik. Ta nie.” |
| 5–15 s | ekran: „Zdarzył mi się slip” → co było tuż przed → jedna akcja | napis: „to był slip, nie porażka” |
| 15–20 s | twarz | „Zapisz, co ją odpaliło. Następnym razem będziesz wiedzieć wcześniej.” · „link w bio” |

Uwaga: „Większość aplikacji…” to porównanie ogólne, bez nazw (ADR-017). [DO WERYFIKACJI: founder sprawdza 3–5 aplikacji z top listy, zanim to powie.]

### Rolka 3: „Dlaczego to zrobiłem” (historia foundera)
| Czas | Obraz | Mowa / tekst na ekranie |
|---|---|---|
| 0–1 s | twarz | „Zrobiłem tę aplikację dla siebie.” |
| 1–10 s | twarz | Własnymi słowami, jak na stronie: stres, nuda, przerwa od „psychicznej” pracy i ręka sama sięga. Chciałem to zamienić na coś prostego. |
| 10–18 s | ekran: jedno dotknięcie → podpowiedzi co 10 s | napis: „bez konta · bez reklam · dane zostają w telefonie” |
| 18–22 s | twarz | „Nie ocenia, jak się nie uda. Link w bio.” |

Rolka 3 odblokowana aktualizacją ADR-018 (2026-12-02).

**Opisy (wzór, rolka 1):**
- IG: „Ochota zwykle trwa kilka minut. Pauseo pomaga je przeczekać: jedno dotknięcie, jedna mała akcja, 2 minuty. Za darmo, bez konta. Link w bio.”
- TikTok: krótszy, język neutralny: „kilka minut, jedno dotknięcie. jak przeczekujesz ochotę?” [HIPOTEZA: słowa „papieros/vape” w opisie mogą ograniczać zasięg, brief sekcja 7]
- YT Shorts, tytuł: „Co zrobić, gdy chce Ci się zapalić (2 minuty)”

---

## I. New Year sprint (28.12.2026 → 31.01.2027) · EN

> Added 2026-12-27. Founder decisions this day: reel 01-B goes live on IG **29–30.12** with no budget; **plan and reels in English and Polish**. Replaces the 29.12–15.01 rows of section C. Everything else in this plan (B, D, E, F) still applies. Polish version below (I-PL). **Update 2026-12-27 (later):** no founder-on-camera recordings for now; reel 01-B is the only promo video in this sprint. FB page exists (https://www.facebook.com/people/Pauseoapp/61598032984622/); IG @pauseo.app is live (creator account, welcome post 27.12: https://www.instagram.com/p/DhdgcxPjlYa/). The 6-reel gate (E/F) cannot be reached in this sprint: on 31.01 we judge 01-B alone and decide the next format.

### I.1 Why now

- January is the only real demand peak in the category: Google Trends PL +40–80% vs December every year (growth brief, point 8). Lent and World No Tobacco Day show no signal.
- ASO is the only channel that has ever worked for us (growth brief, point 3). The 01.01 Promotional Text is free and needs no review.
- Reel 01-B opens with **"One slip. Now what?"**. That hook is strongest in the first days of January, when resolutions break.

### I.2 Goal and how we know it worked (by 31.01)

| Level | Metric | Target | Source |
|---|---|---|---|
| Hook | % of viewers past 3 s | ≥25% on at least one reel (creative threshold from growth brief, point 11) | IG Insights, TikTok, YT Studio |
| Reach | views per reel after 7 days | ≥1000 on at least one platform (gate E) | as above |
| Outcome | first-time downloads from Web Referrer | >0 in weeks with publications | ASC → App Analytics → Sources |
| Discovery | AlternativeTo listing | live, with a public URL | alternativeto.net |
| Learning | comments in users' own words ("what does your head tell you then?") | material for the "Ochota" series and the vocabulary question | manual |

On 31.01, decide per section E/F: continue, change the hook, change the format.

### I.3 What we have

| Asset | Where | State |
|---|---|---|
| Reel 01-B PL + EN, 21 s, 1080×1920, 30 fps, motion graphics, **no audio track** | branch `marketing/reels-01-b`, `marketing/reels/rolka-1/Pauseo-01-B-PL-EN.zip` | ready; publish pack: `marketing/reels/rolka-1/01-B-publish.md` |
| "Ochota / Kawa" script (founder on camera, two characters) | branch `claude/magical-ramanujan-qy6ug7`, `marketing/reels/rolka-1/script.md` | **on hold** (founder decision 2026-12-27: no face recordings for now) |
| Reels 2 and 3 (section H) | this file | on hold |
| AlternativeTo pack (EN text, icon, 4 screenshots) | `~/Downloads/Pauseo-AlternativeTo.zip`; text copied to `marketing/directories/alternativeto.md`; screenshots already in `docs/assets/appstore/final-en-6.3/` | ready, not submitted; no duplicate found (Jaga, 27.12) |
| Promotional Text PL/EN for 01.01 | I.6 below | accepted 2026-12-27 |

### I.4 Known risks of reel 01-B (publish anyway, as a format test)

1. **No face.** ADR-018 names founder face + screen demo as the first format to test, and in WowCow static automated graphics got ~9 views per post. Founder decision 2026-12-27: 01-B (motion graphics) is the only promo video for now. So this sprint is a **test of the motion-graphics format**; its numbers on 31.01 decide whether the next step is more motion-graphics variants or a face format.
2. **No audio track.** At upload, add a quiet instrumental track from the IG/TikTok library (in-app, no license work). Do not add a synthetic voice (ADR-018).
3. **Label "Pauseo screenshot" / "Zbliżenie ekranu Pauseo"** under the timer, around 6–10 s. It reads like an honesty label, but the circle is a stylised view, not a literal screenshot. Founder decides: keep it or remove it in a later cut. Not a blocker.
4. **One IG account, two languages.** A mixed feed may confuse both audiences. To limit that: bilingual bio, two bio links (`pauseo.app`, `pauseo.app/en`), PL and EN measured in separate rows. At the gate, decide which language leads.

On-screen text claims check (both versions): no efficacy promise, no health numbers, no medication, no shame. The EN line "A nicotine craving often lasts a few minutes, though it varies from person to person" matches the brief ("kilka minut" allowed) and the sourced site copy (NHS). ✅

### I.5 Calendar

> **Founder decision 2026-12-27:** people before channels (growth brief B1, B7). Main channel: App Store Search; one experiment: reel 01-B. Added: 15 personal messages and 5 new conversations. Moved past the 31.01 gate: Reddit, SaaSHub. Moved past 11.01: linking IG↔FB. Removed: the hook variant. Founder time: max 4 h/week. If time gets tight, cut TikTok and YT Shorts first, conversations last.

| Date | Action | Founder time |
|---|---|---|
| Mon 28.12 | Founder: ASC export 07–27.12 (CSV, with sources), caption sentences for 01-B, FB page avatar, bio, phone number visibility. The other FB settings are optional. Jaga: AlternativeTo submission, 11:00 CET (`marketing/directories/alternativeto.md`). | 40 min |
| 28–30.12 | 5 personal messages a day to people who smoke or vape (`marketing/recruitment.md`), 15 in total. | 45 min |
| Tue 29.12, 19:00 CET | **01-B PL** (same file everywhere): IG Reels and FB page by Jaga (FB: direct upload, with founder's consent; founder decision 27.12), TikTok and YT Shorts by the founder. Row in `marketing/log.md`. | 10 min |
| Wed 30.12, 19:00 CET | **01-B EN**: same split, YT title in EN. Row in the log. | 10 min |
| Thu 31.12 | Nothing new. Reply to comments only. | 5 min |
| Fri 01.01 | New Year Promotional Text PL + EN in ASC (I.6), by the founder. Jaga: share 01-B PL to IG and FB Stories; New Year post EN on IG at 16:00 CET (10:00 EST). | 10 min |
| Sat 02.01 | Jaga: pin 01-B PL on the IG profile. Founder: reply to comments; note words people use for cravings. | 10 min |
| Sun 03.01, 19:00 CET | IG post "A slip is not a failure", Jaga (moved from 29.12 so it does not compete with reel 01-B PL; founder decision 27.12). | — |
| Mon 04.01 | Report #1 + heartbeat (section D). | 15 min |
| 04–10.01 | 5 new conversations, 15 min each (did they use it in a real craving, did they come back; Launch Plan D1). Notes without names, outside the repo. | 100 min |
| 06–11.01 | No new recordings. Jaga: Stories, 01-B EN (Thu 07.01), 01-B PL (Mon 11.01). | — |
| Mon 11.01 | Report #2 and decision: downloads per week vs 07–27.12 by source, 01-B hook, conversations. No growth and hook <25% → no new channels, conclusions come from the conversations. AlternativeTo status (Jaga, 11–12.01, no resubmitting). | 30 min |
| 12–15.01 | End of the peak window. Comments, Stories. | — |
| Mon 18.01, 25.01 | Reports #3, #4. | 15 min each |
| Sun 31.01 | **Gate**: ASC (downloads, sources), 01-B metrics per platform and language, comments; decide the next format (more motion-graphics variants or a face format). | 1 h |

Budget: 0 zł. If time gets tight, cut in this order: TikTok and YT Shorts, Stories, conversations last. Never the listing.

### I.6 Promotional Text 01.01 (accepted by the founder 2026-12-27, ≤170 characters, no review)

- PL: „Nowy rok bez presji i bez liczenia dni. Gdy przychodzi ochota zapalić: jedno dotknięcie, jedna mała akcja i 2 minuty. Wpadka niczego nie zeruje. Za darmo, bez konta.”
- EN: "A new year without pressure or day counters. When a craving to smoke or vape hits: one tap, one small action, 2 minutes. A slip doesn't reset anything. Free, no account."
- Change it back to the v1.0 text (`docs/AppStore_Listing_v1.0.md`) around 01.02.

### I.7 Out of scope until 31.01

Paid ads (Meta), Apple Search Ads, attribution SDKs, influencer deals, AI avatar or synthetic voice, automated publishing through our own API integrations (Jaga publishing on schedule with the founder's consent is allowed, founder decision 27.12), app code changes (Inspiration 9.3, growth brief point 11, ADR-014, ADR-018).

---

## I-PL. Sprint noworoczny (28.12.2026 → 31.01.2027)

> Dodane 2026-12-27. Decyzje foundera z tego dnia: rolka 01-B idzie na IG **29–30.12**, bez budżetu; **plan i rolki po angielsku i po polsku**. Zastępuje wiersze 29.12–15.01 z sekcji C. Reszta planu (B, D, E, F) obowiązuje. **Aktualizacja 2026-12-27 (później):** na razie bez nagrań z twarzą foundera; rolka 01-B to jedyne wideo promocyjne w tym sprincie. Strona FB istnieje (https://www.facebook.com/people/Pauseoapp/61598032984622/); konto IG @pauseo.app działa (konto twórcy, post powitalny 27.12: https://www.instagram.com/p/DhdgcxPjlYa/). Bramki 6 rolek (E/F) nie da się osiągnąć w tym sprincie: 31.01 oceniamy samą 01-B i decydujemy o kolejnym formacie.

### I-PL.1 Dlaczego teraz

- Styczeń to jedyny prawdziwy szczyt popytu w kategorii: Google Trends PL co roku +40–80% wobec grudnia (growth brief, pkt 8). Wielki Post i Światowy Dzień bez Tytoniu nie dają sygnału.
- ASO to jedyny kanał, który kiedykolwiek u nas zadziałał (growth brief, pkt 3). Promotional Text z 01.01 jest darmowy i nie wymaga review.
- Rolka 01-B zaczyna się od **„Jedna wpadka. I co teraz?”**. Ten hook najmocniej działa w pierwszych dniach stycznia, gdy postanowienia pękają.

### I-PL.2 Cel i po czym poznamy, że zadziałało (do 31.01)

| Poziom | Metryka | Próg | Źródło |
|---|---|---|---|
| Hook | % widzów po 3 s | ≥25% na co najmniej jednej rolce (próg kreacji, growth brief pkt 11) | IG Insights, TikTok, YT Studio |
| Zasięg | wyświetlenia rolki po 7 dniach | ≥1000 na co najmniej jednej platformie (bramka E) | jw. |
| Wynik | pierwsze pobrania z Web Referrer | >0 w tygodniach publikacji | ASC → App Analytics → Sources |
| Odkrywanie | wpis w AlternativeTo | opublikowany, z publicznym URL | alternativeto.net |
| Nauka | komentarze własnymi słowami („co Ci wtedy mówi głowa?”) | materiał na serię „Ochota” i do pytania o słownik | ręcznie |

31.01 decyzja według sekcji E/F: kontynuujemy, zmieniamy hook albo zmieniamy format.

### I-PL.3 Co mamy

| Materiał | Gdzie | Stan |
|---|---|---|
| Rolka 01-B PL + EN, 21 s, 1080×1920, 30 kl./s, motion graphics, **bez ścieżki audio** | branch `marketing/reels-01-b`, `marketing/reels/rolka-1/Pauseo-01-B-PL-EN.zip` | gotowa; pakiet publikacji: `marketing/reels/rolka-1/01-B-publish.md` |
| Scenariusz „Ochota / Kawa” (founder w kadrze, dwie postacie) | branch `claude/magical-ramanujan-qy6ug7`, `marketing/reels/rolka-1/script.md` | **wstrzymany** (decyzja foundera 2026-12-27: na razie bez nagrań z twarzą) |
| Rolki 2 i 3 (sekcja H) | ten plik | wstrzymane |
| Paczka AlternativeTo (opis EN, ikona, 4 zrzuty) | `~/Downloads/Pauseo-AlternativeTo.zip`; tekst skopiowany do `marketing/directories/alternativeto.md`; zrzuty już są w `docs/assets/appstore/final-en-6.3/` | gotowa, niezgłoszona; duplikatu nie znaleziono (Jaga, 27.12) |
| Promotional Text PL/EN na 01.01 | I-PL.6 | zaakceptowany 2026-12-27 |

### I-PL.4 Znane ryzyka rolki 01-B (publikujemy mimo to, jako test formatu)

1. **Brak twarzy.** ADR-018 jako pierwszy format do testu wskazuje twarz foundera + demo ekranu, a w WowCow statyczne automatyczne grafiki miały ok. 9 wyświetleń na post. Decyzja foundera 2026-12-27: 01-B (motion graphics) to na razie jedyne wideo promocyjne. Sprint jest więc **testem formatu motion graphics**; jego wyniki 31.01 zdecydują, czy dalej robimy warianty motion graphics, czy format z twarzą.
2. **Brak ścieżki audio.** Przy publikacji dodaj cichy instrumentalny podkład z biblioteki IG/TikToka (w aplikacji, bez licencji). Bez syntetycznego głosu (ADR-018).
3. **Podpis „Zbliżenie ekranu Pauseo” / „Pauseo screenshot”** pod zegarem, ok. 6–10 s. Wygląda jak etykieta uczciwości, ale koło to stylizacja, nie dosłowny zrzut. Decyzja foundera: zostawić albo usunąć w kolejnej wersji montażu. Nie blokuje publikacji.
4. **Jedno konto IG, dwa języki.** Mieszany feed może mylić obie grupy. Żeby to ograniczyć: bio PL/EN, dwa linki w bio (`pauseo.app`, `pauseo.app/en`), PL i EN mierzone w osobnych wierszach. Na bramce decyzja, który język prowadzi.

Kontrola claims tekstów na ekranie (obie wersje): bez obietnic skuteczności, liczb zdrowotnych, leków i wstydu. Zdanie EN o tym, że głód nikotynowy często trwa kilka minut, jest zgodne z briefem („kilka minut” dozwolone) i z tekstem strony opartym na NHS. ✅

### I-PL.5 Kalendarz

> **Decyzja foundera 2026-12-27:** ludzie przed kanałami (growth brief B1, B7). Kanał główny: wyszukiwarka App Store; jeden eksperyment: rolka 01-B. Dodane: 15 osobistych wiadomości i 5 nowych rozmów. Odłożone za bramkę 31.01: Reddit, SaaSHub. Odłożone za 11.01: łączenie IG↔FB. Usunięte: wariant hooka. Czas foundera: maks. 4 h/tydz. Gdy brakuje czasu, najpierw odpadają TikTok i YT Shorts, rozmowy na końcu.

| Data | Działanie | Czas foundera |
|---|---|---|
| pon 28.12 | Founder: eksport ASC 07–27.12 (CSV, ze źródłami), zdania do opisów 01-B, strona FB: avatar, bio, widoczność numeru telefonu. Pozostałe ustawienia FB opcjonalne. Jaga: zgłoszenie AlternativeTo, 11:00 CET (`marketing/directories/alternativeto.md`). | 40 min |
| 28–30.12 | 5 osobistych wiadomości dziennie do osób, które palą lub wapują (`marketing/recruitment.md`), razem 15. | 45 min |
| wt 29.12, 19:00 CET | **01-B PL** (wszędzie ten sam plik): IG Reels i strona FB – Jaga (FB: plik wgrany bezpośrednio, za zgodą foundera; decyzja foundera 27.12), TikTok i YT Shorts – founder. Wpis w `marketing/log.md`. | 10 min |
| śr 30.12, 19:00 CET | **01-B EN**: ten sam podział, tytuł YT po angielsku. Wpis w dzienniku. | 10 min |
| czw 31.12 | Nic nowego. Tylko odpowiedzi na komentarze. | 5 min |
| pt 01.01 | Noworoczny Promotional Text PL + EN w ASC (I-PL.6), founder. Jaga: 01-B PL w Relacjach IG i FB; post noworoczny EN na IG o 16:00 CET (10:00 EST). | 10 min |
| sob 02.01 | Jaga: przypięcie 01-B PL na profilu IG. Founder: odpowiedzi na komentarze; notuj słowa, jakimi ludzie opisują ochotę. | 10 min |
| nd 03.01, 19:00 CET | Post na IG „A slip is not a failure”, Jaga (przesunięty z 29.12, żeby nie konkurował z rolką 01-B PL; decyzja foundera 27.12). | — |
| pon 04.01 | Raport nr 1 + heartbeat (sekcja D). | 15 min |
| 04–10.01 | 5 nowych rozmów po 15 min (czy użyli w prawdziwej chwili, czy wrócili; Launch Plan D1). Notatki bez nazwisk, poza repo. | 100 min |
| 06–11.01 | Bez nowych nagrań. Jaga: Relacje, 01-B EN (czw 07.01), 01-B PL (pon 11.01). | — |
| pon 11.01 | Raport nr 2 i decyzja: pobrania/tydzień vs 07–27.12 według źródeł, hook 01-B, rozmowy. Brak wzrostu i hook <25% → bez nowych kanałów, wnioski z rozmów. Status AlternativeTo (Jaga, 11–12.01, bez ponawiania). | 30 min |
| 12–15.01 | Koniec okna szczytu. Komentarze, Relacje. | — |
| pon 18.01, 25.01 | Raporty nr 3 i 4. | po 15 min |
| nd 31.01 | **Bramka**: ASC (pobrania, źródła), metryki 01-B według platformy i języka, komentarze; decyzja o kolejnym formacie (kolejne warianty motion graphics albo format z twarzą). | 1 h |

Budżet: 0 zł. Gdy brakuje czasu, tniemy w tej kolejności: TikTok i YT Shorts, Relacje, rozmowy na końcu. Nigdy listing.

### I-PL.6 Promotional Text 01.01 (zaakceptowany przez foundera 2026-12-27, ≤170 znaków, bez review)

Teksty PL i EN jak w I.6. Powrót do tekstu v1.0 (`docs/AppStore_Listing_v1.0.md`) ok. 01.02.

### I-PL.7 Poza zakresem do 31.01

Płatne reklamy (Meta), Apple Search Ads, SDK atrybucji, współpraca z influencerami, AI-awatar i syntetyczny głos, automatyczna publikacja przez własne integracje API (publikacja przez Jagę według harmonogramu i za zgodą foundera jest dozwolona, decyzja foundera 27.12), zmiany w kodzie aplikacji (Inspiracje 9.3, growth brief pkt 11, ADR-014, ADR-018).
