# Next session prompt (wklej na start nowej sesji)

> Wersja 2026-12-07. Tylko stan bieżący i plan. Historia: `docs/archive/Next_Session_Prompt_2026-12-05.md`.
> Do ok. 07.12 founder pracował **tylko z iPhone'a** (Claude Code w chmurze, repo `pauseo` z GitHuba). Mac z Xcode wraca ok. 07.12 (korekta foundera 05.12; wcześniej zapisane ~19.12).
> **Sesje w chmurze zakładaj w środowisku „pauseo”** (nie „Default”): ma dostęp do `pauseo.app`, `www.pauseo.app`, `apps.apple.com`; bez tego `check_web.sh` i sprawdzanie linku są blokowane.
> **Gałęzie:** sesja w chmurze pracuje na własnej gałęzi `claude/...`. Strona wdraża się tylko z `main`, więc zmiana na stronie = push na `main` (jeśli sesja może) albo PR do `main` i merge w aplikacji GitHub na iPhonie. Na początku sesji `git pull` z `main`.

---

Kontynuujemy Pauseo. Odpowiadaj po polsku. Najpierw przeczytaj: `CLAUDE.md`, `docs/Claude_Workflow.md` (moje zasady pracy, lekcje, praca z iPhone'a), `docs/Current_State.md` (Release readiness, Website), `docs/Marketing_Plan_v0.1.md`, `marketing/brief.md`. Potem `git log -10` i `git status`. Zrób tylko to, o co proszę w tej sesji; jedna sprawa na sesję.

## Stan na 07.12.2026

- **App Store:** 1.0.0 (2) **w sprzedaży od 07.12** (`apps.apple.com/app/id6834943400` zwraca 200, tytuł „Pauseo: Quit Smoking & Vaping”).
- **Strona pauseo.app:** 10 stron (PL/EN), Google: wszystko zaindeksowane poza najnowszą podstroną (prośba o indeksację 02.12), Bing: import + sitemap. Zmiany na dzień premiery (`release-web`: CTA App Store, Smart App Banner, `downloadUrl`, FAQ, `llms.txt`) **scalone na `main` 07.12**.
- **Test strony:** `scripts/check_web.sh` **od premiery zawsze z `--release`**; 07.12 po scaleniu: 0 błędów.
- **Beta / rozmowy:** testował tylko founder. **Z nikim jeszcze nie rozmawiał**; wiadomości i rozmowy w tym tygodniu. Teksty: `marketing/recruitment.md` (zaproszenie do App Store, nie TestFlight).
- **Marketing:** plan `docs/Marketing_Plan_v0.1.md`. Rolka 1 **jeszcze nienagrana** (scenariusz: `marketing/reels/rolka-1/script.md`), nagranie w tym tygodniu. Konta IG/TikTok/YT/FB: [DO WERYFIKACJI: czy założone 06.12; zapytaj foundera].
- **Praca w chmurze 04–07.12 (gałąź `claude/magical-ramanujan-qy6ug7`):** środowisko „pauseo”; `script.md` rolki 1 z pułapkami nagrania (nie klikać „Kończę na teraz”, bez ekranu podsumowania); propozycja serii „Ochota” (founder gra swoją ochotę, scenka + ekran) oraz koncepcji „Nie przewijaj, przeczekaj ze mną” i „0 dni”: czeka na zgodę foundera na przepisanie `script.md`; `check_web.sh --release` nie traktuje daty „Zaktualizowano 2 grudnia 2026” jako tekstu sprzed premiery.
- **Skille** (`.claude/skills/`): `strategic` (ulepszanie promptu, `/strategic`), `content-kit` (wideo; montaż lokalny wymaga Maca z ffmpeg, z iPhone'a montaż w CapCut).

## Procedura Release (07.12): **wykonana** (link 200, `release-web` na `main`, `check_web.sh --release` 0 błędów). Zostaje dla historii.

1. Founder: App Store Connect → Pauseo → iOS App 1.0.0 → **Release This Version** → potwierdź. Status zmienia się na „Processing for App Store”, potem „Ready for Distribution”.
2. Founder otwiera sesję w chmurze (środowisko „pauseo”) i pisze: **„Kliknąłem Release, zrób procedurę Release”**.
3. Claude: `curl -s -o /dev/null -L -w '%{http_code}' https://apps.apple.com/app/id6834943400`. Jeśli nie 200: powiedz founderowi „wróć za godzinę i napisz «sprawdź link»” (nie trzymaj sesji w pętli godzinami). Zwykle do kilku godzin, czasem do 24 h.
4. Po **200**: `git diff main...release-web` (szybki przegląd) → `git merge release-web` → push na `main` (albo PR `release-web` → `main`, founder klika Merge w aplikacji GitHub) → poczekaj na Vercel → `scripts/check_web.sh --release` musi przejść → wpis w `docs/Current_State.md` (data Release, wynik testu) → commit + push.
5. Nie mergować `release-web` przed 200 (przyciski prowadziłyby do 404).
6. Founder: od razu po 200 pierwsze wiadomości z `marketing/recruitment.md`.

## Plan tygodnia (07–13.12) i dalej

| Dzień | Founder | Claude (sesja w chmurze) |
|---|---|---|
| **pon 07.12** | **Release**; lista 15–30 osób (palą / wapują / saszetki) | procedura Release (pkt 3–4) |
| wt 08.12 | wiadomości do znajomych (DM); prośby do adminów FB / moderatorów Reddit | jeśli founder przepisze teksty po swojemu: kontrola faktów i claims |
| śr 09.12 | **nagranie rolki 1** telefonem (według scenariusza, pliki zostają w telefonie) | — |
| czw–pt 10–11.12 | odpowiedzi, umawianie rozmów; AlternativeTo (opis: `docs/Inspiration_Onboarding_Reels.md` sekcja 8) | opis do AlternativeTo/SaaSHub; scenariusze rolek 2–3 w głosie foundera |
| sob–nd 12–13.12 | montaż rolki 1 w CapCut (automatyczne napisy) | poprawa napisów według scenariusza, opisy IG/TikTok/YT, kontrola claims |
| pon 14.12 | pierwszy przegląd metryk ASC (15 min) | wpis w `marketing/log.md` |
| **wt 15.12** | **publikacja rolki 1** (IG, TikTok, YT Shorts, ten sam plik) | — |
| 14–18.12 | **5–10 rozmów po 15 min** (po ok. tygodniu używania), notatka po każdej, bez nazwisk | — |
| **sob 19.12** | wkleić zbiorcze notatki | **raport z bety** (przesunięty z 12.12) → decyzja o v1.1 według `docs/Launch_Plan_v0.1.md` D1 |
| 16–31.12 | 1–2 rolki/tydz. | scenariusze, opisy, cotygodniowy przegląd |
| 01.01 | noworoczny Promotional Text w ASC (bez review) | szkic tekstu |
| 01–15.01 | 3 rolki/tydz. (szczyt popytu) | jw. |
| po powrocie do Maca | `git pull`; instalacja ffmpeg/Whisper (za zgodą), test `content-kit`; v1.1 według decyzji z 19.12 (nowy Xcode, ostrzeżenie 90725) | — |
| 31.01.2027 | **bramka decyzyjna**: ASC (pobrania, źródła), rozmowy, dalszy kierunek | raport |

Jeśli coś się przesunie, ważna jest kolejność: Release → wiadomości → ok. tydzień używania → rozmowy → raport. Rolka 1 jest niezależna od rozmów.

## Rozmowy (15 min, scenariusz)

0. „Notuję bez nazwiska. Mogę?” · 1. „Jak mówisz o tym momencie, kiedy chce Ci się zapalić?” (przed pytaniami o aplikację) · 2. „Kiedy ostatnio to było i co wtedy zrobiłeś/aś?” · 3. „Czy wtedy pomyślałeś/aś o Pauseo? Jeśli nie, dlaczego?” · 4. „Ile razy użyłeś/aś jej w prawdziwej chwili? Wróciłeś/aś?” · 5. „Gdzie się zatrzymałeś/aś? Pytanie o to, co uruchomiło ochotę: za późno, przeszkadzało?” · 6. „Co sprawiłoby, że sięgniesz po nią szybciej?” · 7. „Chciałbyś/chciałabyś zobaczyć, co najczęściej uruchamia Twoją ochotę?” · 8. „Co robiłeś/aś w innych aplikacjach po wpadce? Czy licznik dni coś znaczy?” · 9. „Opisz Pauseo komuś w jednym zdaniu.”

Notatka: `T01 · data · źródło · pali/wapuje/saszetki · użył w prawdziwej chwili? · wrócił? · jego słowo na ten moment · gdzie się zatrzymał · jedno zdanie o Pauseo · najmocniejszy cytat`. Próg OK (D1): ≥50% użyło w prawdziwej chwili, z nich ≥50% wróciło.

## Zasady (skrót; pełne w `CLAUDE.md` i `docs/Claude_Workflow.md`)

- Plan → zgoda → zmiany → `git diff` → commit → push. Nie pytaj o zgodę na edycję i git po akceptacji.
- Nie commituj szumu z `Pauseo/Localizable.xcstrings`. Bez zmian w aplikacji bez zgody (i bez Maca nie da się ich wydać).
- Claims policy: bez obietnic skuteczności, liczb zdrowotnych w marketingu, nazw konkurencji, papierosa w kadrze, wstydu po wpadce.
- Teksty publiczne w głosie foundera; Claude poprawia tylko fakty, bezpieczeństwo i literówki.
- Po każdym wdrożeniu weryfikacja na żywo (`scripts/check_web.sh`, `curl`), nie na słowo.
- Długa sesja → zaktualizuj ten plik i zacznij nową.

## Otwarte

- Odpowiedź z indeksacji `/ile-trwa-glod-nikotynowy` (GSC) → dopiero potem podstrona „Co robić po wpadce”.
- Miękkie domknięcie sukcesu i „Podeślij komuś” (`docs/Inspiration_Onboarding_Reels.md` 7.6): decyzje po raporcie z bety.
- v1.0.1: „Kończę na teraz” na zaproszeniu nie zapisuje wyniku (obserwacja z 21.11).
- Polityka prywatności wspomina TestFlight: po Release do przejrzenia (nie blokuje).
- Pomysł: historie użytkowników na stronie (warunki: `docs/Launch_Plan_v0.1.md` F). Nie przed bramką 31.01.
