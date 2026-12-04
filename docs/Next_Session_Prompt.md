# Prompt na następną sesję (wklej na start nowego wątku)

> Wersja z 2026-11-30. Sekcja „Stan na 30.11 i plan” jest nadrzędna wobec wszystkiego niżej (niższe sekcje to historia i zasady z 22.11).

---

## Start nowej sesji po App Review (instrukcja dla Claude)

1. Przeczytaj: `CLAUDE.md`, ten plik (sekcja „Stan na 30.11 i plan”), `docs/Current_State.md` (Release readiness), `docs/AppStore_Listing_v1.0.md`, `docs/Launch_Plan_v0.1.md` sekcja D1, `docs/Research_Potrzeb_2026-11.md`. `git log -15`, `git status`.
2. Ustal z founderem wynik review i idź właściwą ścieżką:
   - **Zatwierdzone („Ready for Distribution”):** zmiany na stronie są **gotowe na gałęzi `release-web`** (commit `9eedfda`, 02.12): CTA „Pobierz z App Store” zamiast „Chcę testować”, FAQ „Gdzie pobrać Pauseo”, Smart App Banner na wszystkich 10 stronach, `downloadUrl`/`installUrl` w JSON-LD, link w `llms.txt`. **Kolejność (zmiana 02.12):** founder klika Release → Claude sprawdza `curl -L https://apps.apple.com/app/id6834943400` aż do 200 (przed publikacją 404, propagacja do kilku godzin) → `git merge release-web` na `main` (najpierw `git diff main...release-web`) → push → weryfikacja `curl` na żywo. Wcześniejszy merge dałby 404 na przyciskach. Potem wiadomość do testerów z prośbą o uczciwą ocenę (bez proszenia o 5★, bez nagród).
   - **Odrzucone:** przeczytaj treść od Apple (wklei founder), wskaż guideline, zaproponuj odpowiedź w Resolution Center albo najmniejszą poprawkę. Poprawka w kodzie = build 3 (`CURRENT_PROJECT_VERSION` +1 w `project.yml` i pbxproj, QA 15/17/20) i tylko w zakresie wskazanym przez Apple.
   - **Wciąż czeka:** nie ruszaj aplikacji; pracuj nad ścieżkami 2–4 (beta, marketing, SEO).
3. Zasady: odpowiadaj po polsku; nie commituj `Pauseo/Localizable.xcstrings`; przed każdym commitem `git diff` (edytor potrafi nadpisać plik starą wersją); bez nowych funkcji bez zgody foundera; claims policy (bez obietnic skuteczności, liczb zdrowotnych w marketingu, nazw konkurencji).

## Stan na 30.11.2026 i plan (NADRZĘDNE)

> **Aktualizacja 2026-12-05: App Review zaliczone.** Wersja 1.0.0 (2) ma status **„Pending Developer Release”** (Manual release; zrzut z ASC od foundera 05.12, review zakończone ok. 03.12). Link `apps.apple.com/app/id6834943400` zwraca 404, dopóki founder nie kliknie „Release This Version”. Dalej: ścieżka „Zatwierdzone” (Release → link 200 → merge `release-web`).
>
> **Aktualizacja 2026-12-02:** po odrzuceniu 2.1 (Information Needed) uzupełniono 6 punktów w wątku i w App Review Information → Notes (nagranie z iPhone 18 Pro, iOS 27.2) i ponownie zgłoszono build 2: **„Waiting for Review” od 02.12, 00:51 CET**. Nie pisać więcej w wątku. Brak zmiany statusu do 04.12 → developer.apple.com/contact → App Review → status, Submission ID `156e6a10-2945-426c-a904-467a4e5dcb86`.

### Gdzie jesteśmy

- **Wersja 1.0.0 (2): „Waiting for Review” od 02.12, 00:51 CET** (ponowne zgłoszenie). Historia: wysłana 30.11, 01:38; odrzucona 30.11, 03:33 (Guideline 2.1, Information Needed, bez wskazanego błędu w aplikacji); odpowiedź i Notes uzupełnione 02.12. Szczegóły w [planie premiery](Launch_Plan_v0.1.md#priorytet-wydania--app-review-21-30112026). Release: **Manual**, więc zatwierdzenie niczego nie publikuje.
- **ASC kompletne:** listing PL/EN (`docs/AppStore_Listing_v1.0.md`), zrzuty w `docs/assets/appstore/` (z instrukcją odtworzenia), Primary Language EN (ADR-016), Free, bez Chin, bez Mac/Vision Pro, „Data Not Collected”, „nie wyrób medyczny”, 13+.
- **Build 2:** koło w rundzie 2 min, haptyka, pierścień i ✓ na zakończeniu (wątek A zamknięty). QA 14b/20b zaliczone, test wśród znajomych zrobiony.
- **Badanie potrzeb (wątek B):** `docs/Research_Potrzeb_2026-11.md`. Komunikaty w kolejności: (1) pomoc w chwili cravingu, (2) wpadka niczego nie zeruje, (3) za darmo, bez reklam, bez konta, po polsku. Styczeń to jedyny potwierdzony szczyt popytu; Wielki Post bez sygnału.
- **Cel bety:** `docs/Launch_Plan_v0.1.md` sekcja D1 (ryzyko „pamięci” vs „wartości”, progi, ścieżki decyzji o v1.1).

### Plan według ścieżek

**1. Wydanie (najbliższe dni)**

| Kiedy | Co | Kto |
|---|---|---|
| od 02.12 | Czekać na wynik review buildu 2 (nagranie, Notes i ponowne zgłoszenie **zrobione 02.12**). Brak zmiany statusu do 04.12 → kontakt z App Review. Nowe pytanie lub odrzucenie → founder wkleja treść. | founder → Claude |
| po „Ready for Distribution” | Release w ASC → link App Store zwraca 200 → merge gałęzi `release-web` (gotowa 02.12) → weryfikacja `curl`. Nie mergować przed publikacją (404 na przyciskach). | founder (Release), Claude (merge, weryfikacja) |
| po merge strony | Wiadomość do testerów i znajomych z prośbą o uczciwą ocenę (bez proszenia o 5★, bez nagród). | founder |
| rekomendacja | Publikować wcześnie w grudniu: ranking ASO dojrzewa z opóźnieniem (lekcja WowCow), a szczyt popytu to 1–15.01. | — |

**2. Beta i testy (03–12.12; decyzja foundera 02.12: raport 12.12)**

- **02.12:** grupa `BetaPauseoGroup`, build 2 wysłany do Beta App Review, publiczny link utworzony (adres poza repo; działa dopiero po zatwierdzeniu). Po zatwierdzeniu: wysłać wiadomości do 15–30 osób naraz (szablony DM, post FB, scenariusz rozmowy 15 min i szablon notatki: rozmowa 02.12; w rekrutacji nie używać słowa „craving”, bo pytanie 1 bada słownik). Build 2 w Beta App Review: „Waiting for Review” (02.12). Raport z bety: **12.12** (decyzja foundera 02.12, żeby testerzy mieli ~tydzień używania); rozmowy 08–11.12.
- 5–10 rozmów po 15 min, pytania 1–9 z sekcji D1. Po każdej notować 3 rzeczy: użył w prawdziwym cravingu? wrócił? jakim słowem nazywa tę chwilę?
- **12.12: raport z bety** (okres, liczba osób, źródło) → decyzja o v1.1 według ścieżek z D1. Słowo użytkowników → ewentualna zmiana podtytułu lub słów kluczowych (Promotional Text można zmieniać bez review).
- Błąd krytyczny z bety przed publikacją → build 3 (podbić `CURRENT_PROJECT_VERSION`, QA 15/17/20, podmiana buildu w wersji).

**3. Marketing (budżet 5–6 h/tydz., 1 kanał + 1 eksperyment naraz)**

- **Kanał:** ASO (gotowe) + strona. **Eksperyment:** IG Reels ręcznie, twarz jako twórca (ADR-018), hook w 1 s, demo „co zrobić w 2 minuty, gdy chcesz zapalić”. Kryterium porzucenia: brak 1000 wyświetleń na post po 6 postach albo brak pobrań z Web Referrer w ASC.
- Rezerwacja nazw kont (IG, TikTok, YT, FB). **Decyzja 02.12:** ten sam plik ręcznie na IG, TikTok i YT Shorts (IG główne), publikacja ręczna do bramki; pełny plan: `docs/Marketing_Plan_v0.1.md` (pipeline, kalendarz, pomiar, bramka automatyzacji, 3 rolki). Skill `content-kit` gotowy (02.12) + `marketing/brief.md`, `marketing/reels/rolka-1/script.md`; następnie: instalacja ffmpeg/whisper (za zgodą), nagranie rolki 1 przez foundera, test end-to-end.
- Plan na **15.12–15.01** (premiera to proces): 1–2 rolki/tydz. do 31.12, potem 3/tydz. w oknie 1–15.01; 1.01 zmiana Promotional Text na noworoczny (bez review).
- PR (pierwszy do cięcia przy braku czasu): 10–20 mediów PL, temat „darmowa, prywatna aplikacja bez wstydu po wpadce”, wysyłka po publikacji.
- Bez płatnych kampanii do bramki z Growth Brief (≥200 instalacji, mierzalna retencja, hook ≥25%).

**4. SEO (strona pauseo.app)**

- ~~Teraz: Google Search Console i Bing Webmaster Tools~~ **zrobione 02.12:** GSC zweryfikowane TXT, sitemap Success (8 stron), `/`, `/en` i obie podstrony treściowe „URL is on Google”; Bing: import z GSC, sitemap dodany ręcznie. Warunek dla kolejnej podstrony spełniony. **02.12 opublikowano** „Ile trwa głód nikotynowy” (PL/EN, tekst foundera, podpis „twórca Pauseo”, bez imienia); indeksacja obu adresów zgłoszona w GSC i Bing (02.12). Pomysł na historie użytkowników na stronie: odłożony, warunki w `Launch_Plan_v0.1.md` sekcja F.
- Po publikacji: zmiany z ścieżki 1.
- Po sprawdzeniu w GSC, że pierwsze 2 podstrony się indeksują: kolejna podstrona **„Ile trwa głód nikotynowy i co zrobić teraz”** (pytania z „Więcej pytań” w Google, źródło NHS; badanie, sekcja 3), potem „Co robić po wpadce”.
- Linki zwrotne: katalogi aplikacji i zdrowia, profile social z linkiem do strony.

**5. Kolejne iteracje (bez zgody foundera nic nie wchodzi)**

- **v1.0.1 (kandydaci):** poprawki z bety; „Kończę na teraz” na zaproszeniu nie zapisuje wyniku (obserwacja z 21.11).
- **v1.1 (wybór po 12.12 wg D1):** brak sięgania po aplikację → widżet na ekranie blokady / Action Button; nie wracają → wartość pierwszej sesji (karty, ekran końcowy); pytają o wzorce → lokalne podsumowanie wyzwalaczy. Budować nowym Xcode (ostrzeżenie 90725).
- **Bramka 31.01.2027:** ASC (pobrania kompletne, sesje opt-in), rozmowy, decyzja o v1.1 i dalszym kierunku.

### Kalendarz w skrócie

02.12: build 2 ponownie w review (04.12: sprawdzić status) · po zatwierdzeniu: strona + release · po zatwierdzeniu bety: rekrutacja · 08–11.12 rozmowy · 06.12 zamrożenie UI · 12.12 raport z bety · 15.12–15.01 plan treści · 01.01 noworoczny Promotional Text · 31.01 bramka decyzyjna.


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
8. **Konta social**: zarezerwować nazwy (IG, TikTok, YouTube, FB), ~~jedno konto aktywne~~ (zmiana 02.12: IG + TikTok + YT Shorts tym samym plikiem, ręcznie; `docs/Marketing_Plan_v0.1.md`), twarz jako twórca (ADR-018, aktualizacja 02.12).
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
