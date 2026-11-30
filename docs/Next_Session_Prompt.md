# Prompt na następną sesję (wklej na start nowego wątku)

> Wersja z 2026-11-26 (sekcja „Stan na 26.11 i plan do premiery” jest nadrzędna wobec listy „Do zrobienia” niżej). Poprzednia wersja: 2026-11-22.

---

## Stan na 26.11.2026 i plan do premiery (NADRZĘDNE)

**Zrobione 26.11:**
- **Wątek A (grafika w momencie cravingu) zamknięty.** Wypełniające się koło w rundzie 2 min (`4bc016b`), mocniejsza, rosnąca potrójna haptyka na zakończeniu (`09afe8d`), rysujący się pierścień i ✓ na ekranie końcowym tylko po dobrym wyniku (`60f1303`; Reduce Motion: bez animacji; VoiceOver pomija). Odrzucone: „płuco”, „minuty życia”, ikonki zaciągnięć (claims policy, obraz papierosa wywołuje craving). Na symulatorze build przechodzi, **na iPhonie jeszcze niesprawdzone.**
- **Wątek B (badanie potrzeb) zrobiony:** `docs/Research_Potrzeb_2026-11.md`. Wniosek: żadnej zmiany w aplikacji. Wynik idzie do listingu, zrzutów i na stronę. Najmocniejszy komunikat: „Wpadka niczego nie zeruje”, potem „za darmo, bez reklam, bez konta, po polsku”. Okno noworoczne potwierdzone w Trends, a Wielki Post nie daje sygnału (Growth Brief poprawiony).
- QA: dopisane sekcje 14b i 20b (build 2) w `docs/QA_Checklist_v0.1.md`.

**Zrobione 29–30.11:** build 1.0.0 (2) wgrany i przetestowany; ASC kompletne (listing PL/EN w `docs/AppStore_Listing_v1.0.md`, Primary Language EN, zrzuty PL/EN, cena Free, bez Chin, bez Mac/Vision Pro, deklaracja „nie wyrób medyczny”, Manual release); zewnętrzny TestFlight i Beta App Review zgłoszone (founder, 30.11). Cel bety: `docs/Launch_Plan_v0.1.md` sekcja D1. Następny krok: rekrutacja 15–30 osób i 5–10 rozmów (01–07.12).

**Plan (kolejność obowiązuje):**

| Kiedy | Co | Kto |
|---|---|---|
| 26–27.11 | Test na iPhonie (Debug z Xcode): QA 14b i 20b | founder |
| po „OK” | Podbić `CURRENT_PROJECT_VERSION` do **2** (project.yml + `xcodegen`), commit | Claude |
| 27–28.11 | Archive i upload buildu 1.0.0 (2). Po instalacji z TestFlight powtórzyć QA 15, 17 i 20 | founder |
| 27–28.11 (równolegle) | **ASC:** wersja 1.0.0, URL-e (privacy/support/marketing), bez Chin kontynentalnych, „Data Not Collected”, odznaczone „Sign-in required” | founder |
| do 30.11 | Zewnętrzny TestFlight: grupa, publiczny link, Test Information, **Beta App Review z buildem 2** | founder (+ Claude: tekst opisu bety) |
| 01–07.12 | Beta 15–30 osób, 5–10 rozmów. Pytania z `Launch_Plan` sekcja D, plus: (1) jakim słowem nazywasz tę chwilę (głód, ssanie, chęć, craving)? (2) co robiłeś w aplikacjach po wpadce? (3) czy licznik dni coś dla Ciebie znaczy? | founder |
| **06.12** | **Zamrożenie UI** | — |
| 08–10.12 | Zrzuty z buildu 2 w kolejności: (1) moment cravingu i 2 min, (2) wpadka niczego nie zeruje, (3) wyzwalacze, (4) za darmo, bez konta, prywatnie. Listing PL i EN; słowa kluczowe: „rzucić e-papierosa”, „vape”, „saszetki”, bez gołego „e-papieros”. Podmiana makiet CSS na stronie | Claude + founder |
| ~~~15.12~~ **30.11** | Wysyłka do App Review (decyzja foundera 30.11: testy wśród znajomych zrobione, nie czekamy). Release: Manual, więc zatwierdzenie nie publikuje. Problemy z bety → build 3 przed publikacją | founder |
| po zatwierdzeniu | Publikacja, gdy gotowe: strona (`w App Store` zamiast `w grudniu 2026`, Smart App Banner, `downloadUrl`), prośba do testerów o ocenę w dniu premiery. Rekomendacja: wcześnie w grudniu, żeby ranking ASO dojrzał przed oknem 1–15.01 | founder + Claude |
| przed 27.12 | Premiera. Okno popytu 1–15.01 | — |

**Wolne sloty (15–30 min, kiedy jest czas):** Google Search Console i Bing (pkt 9b), rezerwacja nazw kont social (pkt 8), wyłączenie Lambdy IG z WowCow (pkt 9).

---

Kontynuujemy pracę nad Pauseo (iOS, SwiftUI, v1.0.0), publiczna premiera przed 27.12.2026, wysyłka do App Review ~15.12.

Najpierw przeczytaj: `CLAUDE.md`, `docs/Current_State.md`, `docs/Launch_Plan_v0.1.md` (to jest aktualna lista zadań), `docs/PAUSEO_GROWTH_BRIEF.md`, `docs/Inspiration_Onboarding_Reels.md`, ADR-014–018 w `docs/Architecture_Decisions.md`, `docs/Privacy_Safety.md`. Odpowiadaj po polsku. Zasady pracy z mojej pamięci: plan → zgoda → zmiany → `git diff` → commit; przy plikach i git nie pytaj o zgodę, ale przed commitem zawsze `git diff` (VS Code potrafi zapisać nieaktualny bufor).

## Stan na 21.11.2026 (zrobione)

- **Team ID = `36WKZ8Q4L5`** (certyfikat ma `OU=36WKZ8Q4L5`; `5T4Z65558R` to tylko ID osoby w nazwie certyfikatu). Wersja **1.0.0**, build **1**. W `project.yml` i pbxproj.
- **Archive i upload zrobione.** Build 1.0.0 (1) w ASC → TestFlight: Complete, Ready to Submit. Ostrzeżenie 90725 (SDK iOS 26.5; od 04.2027 wymagany Xcode 27) jest tylko informacją: przy v1.1 buduj nowym Xcode.
- **Testy na iPhonie z TestFlight przeszły** (QA sekcja 17 zamknięta). Obserwacja: „Kończę na teraz” na zaproszeniu do 2-minutowej sekwencji nie zapisuje wyniku, więc licznik „Przetrwane cravingi” się nie pokazuje (celowo; w sekwencji ten sam napis prowadzi do pytania o wynik). Pytać o to w becie; kandydat na v1.0.1. Zapisane w `docs/Current_State.md`.
- **Strona pauseo.app działa** (Vercel projekt `pauseo-web`, Root Directory `web`, folder `web/` w tym repo, auto-deploy z `main`). DNS w GoDaddy: A `@` = `216.198.79.1`, CNAME `www` = `5a7864dbec6591f5.vercel-dns-017.com.`; `pauseo.app` główne, `www` przekierowuje. Strony: `/`, `/privacy`, `/support` i wersje `/en/...`. **Jasna, bez trybu ciemnego** (decyzja foundera). Ramki telefonów to makiety CSS z prawdziwych tekstów aplikacji (PL/EN z `Localizable.xcstrings`).
- Stitch: projekt „pauseo.app — website” (`11718551952973042349`), ekran „Pauseo — Top Section” (desktop, białe tło); projekt aplikacji „pauseo — iOS MVP” (`10453210848545566223`). Generowanie często zwraca timeout: nie ponawiaj od razu, sprawdzaj `list_screens`; krótsze prompty działają lepiej. Pobieranie plików tylko przez `mcp__stitch__download_file`.

## Stan na 22.11.2026 (zrobione w ostatnim wątku)

- **SEO strony wdrożone** (`4b01ca9`, `2a22efb`): canonical i hreflang (pl/en/x-default) na wszystkich 6+2 stronach, OG/Twitter, `og-image.png` 1200×630, JSON-LD (Organization, WebSite, MobileApplication, FAQPage na stronach głównych; Article + BreadcrumbList na podstronach), sekcja FAQ, `robots.txt` (zezwala na crawlery AI), `sitemap.xml`, `llms.txt`, `vercel.json` (www → apex, nagłówki, cache). Wszystko zwraca 200 na żywo.
- **Dwie podstrony treściowe:** `/co-robic-gdy-chce-sie-zapalic` i `/en/what-to-do-when-you-want-to-smoke` (7 kroków, źródła NHS/NCI/WHO, bez dawek i leków). **Autor: „twórca Pauseo”** (decyzja 2026-11-21; imię i nazwisko oraz własne doświadczenie można dodać później, to najsilniejszy sygnał zaufania).
- **Decyzja 2026-11-22: sekcja „Co dzieje się w ciele po odstawieniu” (20 min / 8 h / 2 dni, WHO/NHS) ZOSTAJE** na podstronach edukacyjnych. Warunek: tylko tam, ze źródłem; w listingu, reklamach i wideo liczb zdrowotnych nie używamy (zakaz z „Niezmienne ograniczenia” dotyczy marketingu).
- **Poczta `support@pauseo.app` działa** (ImprovMX, plan darmowy: tylko odbiór, przekierowanie na prywatnego Gmaila; MX mx1 10 / mx2 20 + TXT SPF w GoDaddy, `_dmarc` nietknięty). Test przeszedł 22.11, ale mail trafił do spamu: **dodać w Gmailu filtr „Do: support@pauseo.app → nigdy nie wysyłaj do spamu”** (ważne dla maili z App Review). Odpowiadanie jako support@ opcjonalnie później (Gmail „Wyślij jako” + hasło aplikacji; SMTP ImprovMX jest płatny).
- **Lekcja z tego wątku:** po każdej zmianie DNS sprawdzać wynik na serwerze autorytatywnym (`dig MX pauseo.app @ns19.domaincontrol.com`), bo 8.8.8.8 i 1.1.1.1 trzymają cache do godziny; błąd (dwa razy mx1 zamiast mx2) wyłapał dopiero zrzut ekranu.

## Do zrobienia (w tej kolejności)

1. ~~`support@pauseo.app`~~ **zrobione 22.11** (patrz wyżej). Filtr antyspamowy w Gmailu dodany 22.11.
2. **Deploy strony sprawdzony 22.11** (200 na wszystkich adresach, `curl --resolve pauseo.app:443:216.198.79.1`). Wersja mobilna strony i podstron treściowych obejrzana na telefonie 22.11.
3. **ASC**: zmienić wersję „1.0” na **1.0.0** (Distribution). Wpisać Privacy Policy URL `https://pauseo.app/privacy`, Support URL `https://pauseo.app/support`, Marketing URL `https://pauseo.app`. Wykluczyć Chiny kontynentalne (Pricing and Availability). App Privacy: „Data Not Collected”. Odznaczyć „Sign-in required”.
4. **Zewnętrzny TestFlight**: grupa zewnętrzna + publiczny link, Test Information (opis bety, e-mail `support@pauseo.app`), Beta App Review.
5. **Zrzuty ekranu z TestFlight** (Home, karta w sekwencji, zakończenie z licznikiem, slip). Wstawić je na stronę zamiast makiet CSS i do listingu (6 zrzutów, każdy z jedną korzyścią, #1 = moment cravingu, bez nazw konkurencji).
6. **Rekrutacja bety (15–30 osób) i 5–10 rozmów** (01–07.12): słownik („craving” czy „głód/ssanie/chęć zapalenia”), gdzie się zatrzymali, co z „Kończę na teraz”. Pytania są w `docs/Launch_Plan_v0.1.md`, sekcja D.
7. **Listing PL i EN** (do 08.12 wg ADR-016, inaczej fallback PL-only): tytuł, podtytuł, słowa kluczowe, opis, promo text, copyright; audyt top 10 konkurencji w PL (wewnętrznie).
8. **Konta social**: zarezerwować nazwy (IG, TikTok, YouTube, FB), jedno konto aktywne (rekomendacja: IG Reels), ręcznie, twarz jako twórca (ADR-018), bez automatyzacji.
9. **Higiena**: wyłączyć martwą Lambdę IG z WowCow (brief Q11).
9b. **SEO (kod gotowy 2026-11-21, do zrobienia ręcznie po deployu):** (a) Google Search Console: dodać właściwość domeny `pauseo.app` (weryfikacja TXT w GoDaddy), wysłać `https://pauseo.app/sitemap.xml`, poprosić o indeksację `/`, `/en`, `/co-robic-gdy-chce-sie-zapalic` i `/en/what-to-do-when-you-want-to-smoke` (podstrony treściowe są na razie bez imienia autora, podpis „twórca Pauseo”, decyzja foundera 2026-11-21); (b) Bing Webmaster Tools (import z GSC), bo z Bingiem korzysta m.in. ChatGPT Search; (c) po deployu sprawdzić `https://pauseo.app/robots.txt`, `/sitemap.xml`, `/llms.txt`, test „Rich Results” dla FAQPage/MobileApplication; (d) po premierze: dodać `<meta name="apple-itunes-app" content="app-id=...">` (Smart App Banner), link do App Store w JSON-LD (`downloadUrl`) i w `llms.txt`, a w tekstach zamienić „w grudniu 2026” na „w App Store”; (e) linki zwrotne (to one budują widoczność w Google i cytowania AI): wpis w katalogach aplikacji/zdrowia, wzmianki w społecznościach i mediach PL, profile IG/YT z linkiem do pauseo.app; (f) ~~podstrony treściowe~~ zrobione 22.11; kolejne (np. „ile trwa głód nikotynowy”, „co robić po wpadce”) dopiero po sprawdzeniu w Search Console, czy pierwsze dwie się indeksują.

Odłożone (bez mojej zgody nie robić przed premierą): widget/Action Button, przypomnienie w ryzykownej porze, lokalne podsumowanie triggerów, zakres „C”, podsumowanie do udostępnienia, zmiana zachowania „Kończę na teraz”.

Budżet czasu: 5–6 h/tydz. na marketing. Cięcia w kolejności: PR, liczba wideo, nigdy listing i polityka prywatności.

## Niezmienne ograniczenia

Bez backendu, konta, analityki, AI-coacha, HealthKit, porad medycznych, dawek NRT/leków. Bez streaków, odznak i wstydu po wpadce. Copy: spokojne, bezpośrednie, dorosłe. Bez obietnic skuteczności („rzucisz”, „skuteczne”, „oparte na dowodach”), bez liczb zdrowotnych w marketingu, bez nazw konkurencji w metadanych, bez papierosa w kadrze i fear appeals. Strona: bez cookies, bez analityki, bez Meta Pixel, bez fontów z zewnętrznych serwerów (RODO). Nie commitować szumu z `Localizable.xcstrings` ani zmian Xcode w pbxproj bez `git diff` (nie klikać „Remove stale”: skasowałoby tłumaczenia kart wsparcia i liczby mnogiej). Tylko prawdziwe teksty aplikacji w makietach; żadnych wymyślonych liczb, ocen ani opinii.

## Co wie najlepszy 1% (psychologia, UX, marketing) w takich aplikacjach: zaadaptuj jako sugestie, nie dogmaty

Dla każdego punktu: zakwestionuj go względem kanonu produktu, oznacz [HIPOTEZA] / [DO WERYFIKACJI] i zaproponuj najtańszy test w ramach ADR-014 (ASC + rozmowy, bez analityki). Nie wprowadzaj niczego do aplikacji bez mojej zgody.

**Psychologia**
1. **Chęć zapalenia mija sama** (urge surfing, Marlatt; NHS: zwykle kilka minut). Najsilniejszy komunikat to nie „walcz”, tylko „to minie, a Ty masz plan na te minuty”. Wykorzystać w copy listingu, strony i wideo. Zweryfikować sformułowania ze źródłami z `support_cards.json`.
2. **Plany „jeśli–to”** (implementation intentions, Gollwitzer): „Gdy po kawie przychodzi ochota, zrobię X” działa lepiej niż ogólna motywacja [DO WERYFIKACJI: wielkość efektu]. Pytanie o trigger po fakcie to materiał na przyszłą, lokalną podpowiedź w v1.1, nie teraz.
3. **Efekt naruszenia abstynencji** (Marlatt): jedna wpadka → „i tak wszystko stracone”. Liczniki dni to wzmacniają. To jest nasz wyróżnik; przekazywać go konkretnym zdaniem, nie hasłem („licznik nigdy nie spada”).
4. **Poczucie własnej skuteczności** (Bandura): licznik „przetrwanych cravingów” to dowód „dałem radę”, a nie punktacja. Zawsze pokazywać jako fakt, nigdy jako nagrodę czy rywalizację.
5. **Appeals strachu bez poczucia skuteczności zwiększają unikanie** (Witte, model EPPM) [DO WERYFIKACJI]. Dlatego zero obrazów płuc i „palenie zabija”; zawsze „masz co zrobić teraz”.
6. **Reaktancja** (Brehm): „musisz”, „powinieneś” budzą opór. Tekst autonomii („możesz”, „jeśli chcesz”, „skończ w każdej chwili”) jest już w aplikacji; trzymać ten ton też w marketingu.
7. **Peak-end rule** (Kahneman): użytkownik zapamiętuje szczyt i koniec. Końcowe ekrany (zakończenie cravingu, slip) są ważniejsze niż reszta; testować je w rozmowach jako pierwsze.
8. **Efekt świeżego startu** (Dai, Milkman, Riis 2014): ludzie podejmują zmiany po „datach-początkach” (Nowy Rok, poniedziałek, Popielec). Używać do **czasu pozyskiwania** (okno 1–15.01, Wielki Post od 10.02.2027), ale nie do mechaniki w aplikacji („zacznij od nowa” zostaje zakazane).

**UX**
9. **Czas do pierwszej pomocy**: w tej kategorii liczą się sekundy. Mierzyć w rozmowach: ile dotknięć i sekund od otwarcia do pierwszej podpowiedzi. Największa dźwignia po premierze to dostęp jednym ruchem (widget ekranu blokady, Action Button) w v1.1, bo moment użycia jest nieplanowalny.
10. **Moment odkrycia ≠ moment użycia**: ludzie instalują, gdy są zmotywowani (styczeń), a używają w losowej chwili głodu. Onboarding ma „przygotować na ten moment” (np. opcjonalne 30-sekundowe demo, hipoteza v0.2 w `Inspiration_Onboarding_Reels.md`), a nie zbierać dane.
11. **Domyślne ustawienia i 3–5 opcji** zamiast wyboru z dużej listy; pierwszy ekran z jednym działaniem. Już stosowane; chronić przed „dopisywaniem” funkcji.
12. **Konkret wygrywa z urokiem** (rolka 3): „2 minuty”, „co 10 sekund”, „5 oddechów: wdech na 4, wydech na 6” są wiarygodne dlatego, że są liczbami. Każdy komunikat ma odpowiadać na „co to jest i co z tego mam”.
13. **Sukces w tej kategorii = czasem mniejsze użycie.** Nie optymalizować pod DAU i czas w aplikacji; North Star to „przetrwane cravingi na aktywnego użytkownika”, ale w v1.0 mierzymy go tylko jakościowo.

**Marketing**
14. **Wyszukiwanie w momencie głodu to osobny, wysokointencyjny kanał.** Ludzie wpisują potoczne frazy („jak przestać chcieć zapalić”, „ile trwa głód nikotynowy”, „ssanie na papierosa”), a nie „aplikacja do rzucania”. Zbadać frazy w rozmowach i w ASC → Sources/Search; rozważyć 3–5 krótkich, rzetelnych stron na pauseo.app (ze źródłami WHO/NHS) jako kanał, który działa bez social mediów [HIPOTEZA; najtańszy test: jedna strona + Search Console].
15. **Kupujący ≠ jedyny odbiorca**: osoby bliskie (partner, rodzic, przyjaciel) szukają, jak pomóc. Wątek „podeślij komuś, kto próbuje rzucić” jest w briefie (6.3). Dla osoby rzucającej udostępnianie jest wstydliwe i prywatne, więc dobrze działa tylko, gdy nie ujawnia jej (karta z faktem i linkiem, nie „używam Pauseo”).
16. **Zaufanie przy danych wrażliwych buduje konkret, nie hasło**: „co dokładnie zapisujemy i gdzie” (jest w polityce) + odnośnik do etykiety prywatności w App Store, gdy będzie opublikowana. Nie obiecywać nic, czego nie da się sprawdzić.
17. **Pierwsze oceny decydują o konwersji listingu.** Prośba o ocenę tylko po sukcesie (jest w aplikacji; w TestFlight się nie pokaże). Przed premierą poprosić betatesterów o recenzję w dniu publikacji. Nie kupować i nie wymyślać opinii.
18. **Jedna twarz, jeden format, powtarzalność**: konto od zera nie zbuduje zasięgu przed premierą. Cel eksperymentu to sprawdzić hooki (pierwsza sekunda) i mieć materiał na styczeń. Hook z audytu: „Większość aplikacji do rzucania palenia zadaje 10 pytań, zanim pomoże. Pauseo ma jeden ekran” (wolno ogólnie, bez nazw; najpierw policzyć ekrany konkurencji).
19. **Kanały zaufania w PL** (Telefoniczna Poradnia Pomocy Palącym, apteki, psychologowie uzależnień) dają rekomendację, której nie kupisz reklamą. Zacząć od jednej rozmowy z ekspertem o recenzji kart wsparcia (Q10 w briefie).
20. **Premiera to proces, nie dzień**: szczyt styczniowy trwa ~2 tygodnie; plan wideo, PR i maili rozpisać na 15.12–15.01, a nie na jeden dzień.

## Jak pracować w tej sesji (prompt na nowy wątek)

ROLA: Head of Growth + agent prowadzący projekt Pauseo. Po polsku, konkretnie, bez przytakiwania.

CEL: ustalić kompletny plan na 15.12–15.01 (wysyłka do App Review ~15.12, premiera przed 27.12.2026, okno noworoczne) i ruszyć z punktem 3 listy „Do zrobienia” (ASC).

**KROK 1. Audyt kompletności** (czytaj, nie zmieniaj plików). Przeczytaj: `CLAUDE.md`, `docs/PAUSEO_GROWTH_BRIEF.md`, `docs/Launch_Plan_v0.1.md`, `docs/Current_State.md`, ADR-012–018, `docs/Privacy_Safety.md`, `git log -15`. Tabela: Źródło | Co już wdrożone | Czego brakuje lub jest sprzeczne. Sprawdź zwłaszcza, czy `Current_State.md` i `Launch_Plan_v0.1.md` odzwierciedlają stan z „Stan na 22.11.2026”; jeśli nie, zaproponuj poprawki.

**KROK 2. Propozycja następnych kroków** (max 5 pozycji): cel | pierwszy krok | godziny (budżet 5–6 h/tydz.) | metryka (kompletna czy opt-in) | kryterium stop | czego potrzebujesz ode mnie. Kolejność od największego wpływu na premierę. Zasada z WowCow: 1 kanał + 1 eksperyment naraz, każdy z kryterium porzucenia; każdy automat z heartbeatem; test end-to-end po każdym wdrożeniu.

**KROK 3. Emocje w copy (sugestia do akceptacji):** Pauseo nazywa emocję, którą człowiek już czuje (ulga, kontrola, brak wstydu po wpadce); nie kreuje potrzeby strachem ani poczuciem winy (kanon: spokojnie, dorośle, bez wstydu, bez fear appeals). Zaproponuj 3 warianty hooka do wideo/listingu zgodne z ADR-017 i claims policy; bez nazw konkurencji, bez liczb zdrowotnych w marketingu.

ZASADY: plan → moja zgoda → zmiany → `git diff` → commit. Bez nowych funkcji w aplikacji. Nie commituj szumu z `Localizable.xcstrings`. Raporty z okresem, typem metryki i źródłem. Konflikt z kanonem zgłoś wprost i zaproponuj alternatywę. Po każdej zmianie DNS lub wdrożeniu weryfikuj wynik na żywo (autorytatywny serwer, `curl`), a nie tylko po moim „zrobione”.
