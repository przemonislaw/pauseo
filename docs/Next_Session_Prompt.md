# Next session prompt (wklej na start nowej sesji)

> Wersja 2026-12-05. Tylko stan bieżący i plan. Historia: `docs/archive/Next_Session_Prompt_2026-12-05.md`.
> Do ~19.12 founder pracuje **tylko z iPhone'a** (Claude Code w chmurze, repo `pauseo` z GitHuba). Mac z Xcode niedostępny.
> **Sesje w chmurze zakładaj w środowisku „pauseo”** (nie „Default”): ma dostęp do `pauseo.app`, `www.pauseo.app`, `apps.apple.com`; bez tego `check_web.sh` i sprawdzanie linku są blokowane.
> **Gałęzie:** sesja w chmurze pracuje na własnej gałęzi `claude/...`. Strona wdraża się tylko z `main`, więc zmiana na stronie = push na `main` (jeśli sesja może) albo PR do `main` i merge w aplikacji GitHub na iPhonie. Na początku sesji `git pull` z `main`.

---

Kontynuujemy Pauseo. Odpowiadaj po polsku. Najpierw przeczytaj: `CLAUDE.md`, `docs/Claude_Workflow.md` (moje zasady pracy, lekcje, praca z iPhone'a), `docs/Current_State.md` (Release readiness, Website), `docs/Marketing_Plan_v0.1.md`, `marketing/brief.md`. Potem `git log -10` i `git status`. Zrób tylko to, o co proszę w tej sesji; jedna sprawa na sesję.

## Stan na 05.12.2026

- **App Store:** 1.0.0 (2) zatwierdzone, status „Pending Developer Release” (Manual). **Release: pon 07.12 rano** (decyzja foundera).
- **Strona pauseo.app:** 10 stron (PL/EN), Google: wszystko zaindeksowane poza najnowszą podstroną (prośba o indeksację 02.12), Bing: import + sitemap. Zmiany na dzień premiery czekają na gałęzi **`release-web`** (CTA App Store, Smart App Banner, `downloadUrl`, FAQ, `llms.txt`); merge bez konfliktów.
- **Test strony:** `scripts/check_web.sh` (przed premierą przechodzi; po premierze `--release`).
- **Beta:** TestFlight zatwierdzony, testował tylko founder. Od 07.12 rekrutujemy do **App Store** (teksty: `marketing/recruitment.md`). Raport z bety: **12.12**.
- **Marketing:** plan `docs/Marketing_Plan_v0.1.md` (IG + TikTok + YT Shorts tym samym plikiem, ręcznie; bramka automatyzacji; kryterium: po 6 rolkach <1000 wyświetleń i 0 pobrań z Web Referrer → zmiana formatu). Scenariusz rolki 1: `marketing/reels/rolka-1/script.md`. Konta social: jeszcze niezałożone.
- **Skille** (`.claude/skills/`): `strategic` (ulepszanie promptu, `/strategic`), `content-kit` (wideo; montaż lokalny wymaga Maca z ffmpeg).

## Procedura Release (07.12, z iPhone'a)

1. Founder: App Store Connect → Pauseo → iOS App 1.0.0 → **Release This Version** (Safari w trybie „wersja na komputer” [DO WERYFIKACJI: czy aplikacja App Store Connect na iPhone'a ma ten przycisk]).
2. Claude: co ok. 15 min `curl -s -o /dev/null -L -w '%{http_code}' https://apps.apple.com/app/id6834943400` aż do **200** (zwykle do kilku godzin).
3. Claude: `git diff main...release-web` → `git merge release-web` → push na `main` (jeśli sesja nie może pushować na `main`: PR `release-web` → `main` i founder klika Merge w aplikacji GitHub) → Vercel wdraża → `scripts/check_web.sh --release` musi przejść → wpis w `docs/Current_State.md`.
4. Founder: wiadomości z `marketing/recruitment.md` (znajomi od razu; grupy FB i Reddit po zgodzie adminów/moderatorów). Prośba o szczerą ocenę, bez 5★ i bez nagród.
5. Nie mergować `release-web` przed 200 (przyciski prowadziłyby do 404).

## Plan dzień po dniu

| Dzień | Founder | Claude (sesja w chmurze) |
|---|---|---|
| nd 06.12 | konta IG, TikTok, YT, FB (ta sama nazwa, bio + pauseo.app); lista 15–30 osób do wiadomości | — |
| **pon 07.12** | **Release** rano; wiadomości do znajomych; prośby do adminów FB / moderatorów Reddit | procedura Release (pkt 2–3) |
| wt 08.12 | zgłoszenie do AlternativeTo (opis: `docs/Inspiration_Onboarding_Reels.md` sekcja 8) | sprawdzić indeksację nowej podstrony (founder wysyła zrzut z GSC); dopracować opis do SaaSHub |
| śr 09.12 | SaaSHub (ręcznie); nagranie rolki 1 telefonem | scenariusze rolek 2–3 w głosie foundera; opisy IG/TikTok/YT; kontrola claims |
| 08–11.12 | 5–10 rozmów po 15 min, notatka po każdej (bez nazwisk) | — |
| sob 12.12 | wkleić zbiorcze notatki | **raport z bety** → decyzja o v1.1 według `docs/Launch_Plan_v0.1.md` D1 |
| 13–14.12 | montaż rolki 1 w CapCut na iPhonie (automatyczne napisy) | poprawić napisy według scenariusza, kontrola claims |
| pon 14.12 | pierwszy przegląd metryk (15 min) | podsumowanie tygodnia, wpis w `marketing/log.md` |
| **wt 15.12** | **publikacja rolki 1** na IG, TikTok, YT Shorts | — |
| 16–31.12 | 1–2 rolki/tydz. | scenariusze, opisy, cotygodniowy przegląd |
| 01.01 | noworoczny Promotional Text w ASC (bez review) | szkic tekstu |
| 01–15.01 | 3 rolki/tydz. (szczyt popytu) | jw. |
| po powrocie do Maca | instalacja ffmpeg/Whisper (za zgodą), test `content-kit`; v1.1 według decyzji z 12.12 (nowy Xcode, ostrzeżenie 90725) | — |
| 31.01.2027 | **bramka decyzyjna**: ASC (pobrania, źródła), rozmowy, dalszy kierunek | raport |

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
- Pomysł: historie użytkowników na stronie (warunki: `docs/Launch_Plan_v0.1.md` F). Nie przed bramką 31.01.
