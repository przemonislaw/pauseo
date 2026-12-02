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
