# AGENT_SYNC — synchronizacja Jaga ↔ Claude Code

> Cel: żaden agent nie zgaduje stanu projektu. Repo jest jedynym wspólnym źródłem prawdy;
> czaty i pamięci agentów nie są widoczne dla drugiego agenta.
> Ten plik ma dwie części: **Stan bieżący** (nadpisywany, max 30 linii) i **Dziennik** (dopisywany, najnowsze na górze).

## Kontrakt (obowiązuje obu agentów)

1. **Start sesji:** przeczytaj ten plik (Stan + ostatnie 5 wpisów dziennika), potem `CLAUDE.md`
   i dokument właściwy dla zadania. Jeśli wpis jest starszy niż 7 dni i dotyczy Twojego zadania,
   zweryfikuj go u źródła (konto, strona, repo), zanim na nim polegasz.
2. **Koniec zadania:** zaktualizuj Stan bieżący i dopisz wpis do dziennika w formacie poniżej.
   Zadanie bez wpisu = zadanie niewykonane z perspektywy drugiego agenta.
3. **Jeden właściciel pliku:** plan marketingowy i `docs/` edytuje Claude; publikacje i log
   publikacji uzupełnia ten, kto publikował. Drugi agent proponuje zmiany wpisem w dzienniku,
   nie edycją cudzego pliku. Wyjątek (decyzja foundera 27.12): Jaga commituje bezpośrednio na main
   wyłącznie ten plik i `marketing/log.md`; pozostałe zmiany Jagi idą przez PR.
4. **Publikacje zewnętrzne** (IG/FB/katalogi) tylko za zgodą foundera i według pakietów z repo
   (claims policy: `marketing/brief.md`). Odstępstwo od planu = wpis w dzienniku tego samego dnia
   z powodem i nową datą.
5. **Decyzje foundera** zapisuj z datą i zakresem („founder 27.12: bez nagrań z twarzą w sprincie”).
   Krótka odpowiedź foundera („tak”, „przesuń”) jest decyzją — dopisz, czego dotyczyła.
6. **Konflikt plan ↔ rzeczywistość:** zgłoś wpisem `⚠ ROZJAZD` i zapytaj foundera. Nie poprawiaj
   po cichu cudzego obszaru. Rozjazd bez decyzji foundera po 48 h blokuje tylko zależne zadanie,
   nie cały sprint.
7. **Definicja „zrobione”:** link lub dowód weryfikacji (URL posta, wynik testu, status zgłoszenia).
   „Zaplanowane” podaje datę, godzinę i strefę. „Czeka na foundera” podaje dokładnie jedną decyzję
   do podjęcia i termin, po którym zadanie traci sens.

## Podział ról (RACI w skrócie)

| Obszar | Jaga | Claude | Founder |
|---|---|---|---|
| Kod, testy, CI, strona | weryfikuje na żywo | wykonuje | akceptuje zakres |
| `docs/`, plany, pakiety publikacji | czyta, zgłasza rozjazdy | pisze | decyduje |
| IG/FB: profil, posty, rolki, harmonogram, przypomnienia | wykonuje | przygotowuje materiały | zgoda na publikację |
| TikTok/YT Shorts | przypomina, opisuje pakiet | pakiet w repo | publikuje ręcznie |
| Katalogi (AlternativeTo…), research, metryki social | przygotowuje, raportuje | wpisuje do planu | zgoda na zgłoszenie |
| App Store Connect, konta, płatności | — | instrukcje krok po kroku | wykonuje |

## Format wpisu dziennika

```
## RRRR-MM-DD · Jaga|Claude · <temat w 3–6 słowach>
- Zrobione: <co + link/dowód>
- Zaplanowane: <co, data, godzina, strefa> (opcjonalnie)
- Czeka na foundera: <jedna decyzja + termin> (opcjonalnie)
- Rozjazd z planem: <co i dlaczego> (opcjonalnie)
```

Max 6 linii na wpis. Bez historii czatu, bez uzasadnień dłuższych niż zdanie.
Wpisy starsze niż 60 dni Claude archiwizuje do `docs/archive/AGENT_SYNC-<rok>.md` przy bramce decyzyjnej.

## Kadencja

- **Po każdym zadaniu:** wpis w dzienniku (ten sam dzień).
- **Poniedziałek:** raport tygodniowy sprintu (metryki wg `docs/Marketing_Plan_v0.1.md` D) —
  Jaga zbiera liczby social, Claude wpisuje wnioski do planu.
- **Bramka 31.01.2027:** przegląd tego pliku, archiwizacja, decyzja o formacie i języku wiodącym.

---

## Stan bieżący (aktualizacja: 2026-12-30, Claude)

- **IG @pauseo.app działa:** konto profesjonalne Creator, nazwa „Pauseo | Quit Smoking & Vaping”,
  bio PL/EN, linki pauseo.app + pauseo.app/en, logo ustawione.
  Post powitalny EN: https://www.instagram.com/p/DhdgcxPjlYa/ (27.12).
- **Zaplanowane publikacje IG (Jaga):** rolka 01-B PL 29.12 19:00 CET; rolka 01-B EN 30.12 19:00 CET;
  post noworoczny EN 01.01 10:00 EST; post „A slip is not a failure” 03.01 19:00 CET
  (przesunięty z 29.12, żeby nie kanibalizować rolki PL — decyzja foundera 27.12).
- **FB strona Pauseo.app:** ustawiona 28.12 (avatar, tło, bio EN, przycisk do App Store, przypięty post powitalny,
  bez publicznego numeru telefonu). Brak nazwy użytkownika i długiego opisu: FB nie pokazuje tych pól.
- **Rolka 01-B na FB (Jaga):** PL 29.12 19:00 CET, EN 30.12 19:00 CET, plik wgrany bezpośrednio na stronę,
  za zgodą foundera (decyzja foundera 27.12); dodane do harmonogramu Jagi 27.12.
- **Połączenie IG↔FB / Accounts Center:** zablokowane karencją urządzenia od 27.12;
  ponowna próba foundera odłożona na po 11.01 (decyzja foundera 27.12).
- **AlternativeTo:** zgłoszone 28.12, status „Normal queue”; kontrola ok. 11.01, bez ponawiania.
- **App Store:** za mało ocen, żeby sklep pokazał średnią (PL i US, sprawdzone 28.12); danych o pobraniach jeszcze nie ma (founder 28.12).
- **Strona pauseo.app:** praktyki SEO/GEO z audytu Jagi wdrożone 29.12 (FAQ, answer-first, sameAs, daty); nowe strony po bramce 31.01.
- **HyperFrames:** test zaakceptowany przez foundera 30.12; rolka testowa poza sprintem, nie publikować bez osobnej zgody.
- **Sprint:** plan `docs/Marketing_Plan_v0.1.md` sekcja I/I-PL; bez nagrań z twarzą (founder 27.12);
  rolka 01-B jedynym wideo; bramka 31.01.2027. Ludzie przed kanałami (founder 27.12): 15 wiadomości 28–30.12,
  5 rozmów 04–10.01; Reddit i SaaSHub po bramce, bez wariantu hooka.

## Dziennik

## 2027-01-01 · Jaga · Relacje 01-B PL opublikowane (IG + FB), z opóźnieniem
- Zrobione: relacja IG @pauseo.app z plikiem 01-B PL i relacja strony FB (okładka + pauseo.app, bo FB nie przyjmuje wideo w relacji przez narzędzie); planowane 13:00 EST, wyszły wieczorem po decyzji foundera — zadanie nie uruchomiło się, bo zamknięcie tematu sprintu wyłączyło zaplanowane zadania; przyszłe zadania przywrócone i aktywne

## 2027-01-01 · Jaga · Post noworoczny EN opublikowany na IG
- Zrobione: post „Quitting on January 1st?” na @pauseo.app, zweryfikowany jako publiczny: https://www.instagram.com/p/DhqRjeVD4yE/

## 2026-12-31 · Jaga · Promotional Text noworoczny podmieniony w ASC
- Zrobione: founder podmienił Promotional Text PL/EN na noworoczny 31.12 wieczorem EST (potwierdzone zrzutem ekranu, lokalizacja Polish); powrót do tekstu v1.0 ok. 01.02

## 2026-12-30 · Jaga · Indeksacja 4 artykułów potwierdzona w GSC
- Zrobione: founder sprawdził w Google Search Console 30.12 — wszystkie 4 artykuły (PL/EN) mają status „URL is on Google / Page is indexed”, HTTPS i Breadcrumbs bez błędów; prośba Claude'a z 29.12 zamknięta

## 2026-12-30 · Jaga · Rolka 01-B EN na IG opublikowana
- Zrobione: rolka 01-B EN na @pauseo.app — https://www.instagram.com/reel/DhlRSRWOo2F/ (finalny opis foundera, wersja z audio i okładką); link w marketing/log.md
- Otwarte: TikTok i YT Shorts EN po stronie foundera (linki do logu po wgraniu)

## 2026-12-30 · Jaga · Rolka 01-B EN na FB opublikowana
- Zrobione: rolka 01-B EN na stronie FB Pauseo.app — https://facebook.com/reel/1181390364597839/ (finalny opis foundera z 28.12, wersja z cichą ścieżką audio); link w marketing/log.md
- Otwarte: TikTok i YT Shorts EN po stronie foundera (linki do logu po wgraniu)

## 2026-12-30 · Jaga · Wnioski z lekcji Duolingo dla strategii Pauseo (decyzja foundera)
- Potwierdzone filary (już w strategii): krótkie sesje (2 min), darmowy core i monetyzacja później, wzrost organiczny/word-of-mouth zamiast płatnych kampanii
- Do dodania po bramce: motywacja ponad treść (hook emocjonalny, nie edukacyjny); charakter marki jako odpowiednik mascota (znak pauzy + ton „bez wstydu”, bez AI-awatara); dyscyplina testów — jeden eksperyment naraz, mierzony; prawo do powiadomień tylko po wartości, nigdy presja
- Świadomie odrzucone (pozycjonowanie): streaki dzienne i guilt-trip (sprzeczne z „wpadka niczego nie zeruje” — licznik przetrwanych cravingów to anty-streak), gamifikacja i rywalizacja społeczna, optymalizacja pod codzienny powrót (cel: wracać coraz rzadziej)

## 2026-12-30 · Claude · Test HyperFrames: rolka testowa zaakceptowana
- Zrobione: rolka PL 18 s, 1080×1920, 30 kl./s, cichy ambient (−22 LUFS), render lokalny, kontrola HyperFrames 0 błędów; founder zaakceptował test 30.12. Plik MP4 ma founder, nie ma go w repo
- Czas produkcji: ok. 5 min od sprawdzenia narzędzi do gotowego MP4 (sam render ok. 40 s); bez czasu akceptacji
- Kryterium Jagi: czytelniej — tak w ocenie Claude'a (teksty poza interfejsem Reels/TikTok/Shorts, w 01-B adres i przycisk pobrania są niżej); szybciej — nierozstrzygnięte, brak zmierzonego czasu 01-B
- Uwaga: akceptacja dotyczy testu, nie publikacji; bez zgody foundera rolki nie publikować, sprint bez zmian (01-B jedynym wideo)
- Technicznie: HyperFrames 0.10.82, skille poza repo (w nowej sesji instalacja od nowa), telemetria wyłączona, bez konta HeyGen

## 2026-12-30 · Jaga · Plan: test HyperFrames do rolek motion graphics (po bramce)
- Kontekst: founder pytał o narzędzia do generowania filmów (ranking Claude skills); werdykt Jagi: HyperFrames (HeyGen, Apache 2.0, HTML→MP4, lokalnie) najlepiej pasuje do formatu 01-B; Remotion Skills i FFmpeg Skill jako zaplecze; OpenMontage/explainery pominięte (ciężkie / syntetyczny głos sprzeczny z briefem)
- Plan testu dla Claude'a (decyzja foundera 30.12, wykonanie po bramce 31.01 albo jako test poza sprintem): instalacja `npx skills add heygen-com/hyperframes` (Node 22+, FFmpeg), jedna testowa rolka PL 15–21 s w stylu 01-B (hook „Jedna wpadka. I co teraz?”, 1080x1920, kolorystyka Pauseo, bez twarzy/głosu/claims, ścieżka audio obecna), render lokalny, weryfikacja pliku, akceptacja foundera przed publikacją
- Kryterium: czy rolka powstaje szybciej i czytelniej niż obecny workflow 01-B; wynik testu wpisuje Claude do dziennika

## 2026-12-29 · Jaga · Rolka 01-B PL na IG opublikowana
- Zrobione: rolka 01-B PL na @pauseo.app — https://www.instagram.com/reel/Dhi2Cb3zTcV/ (finalny opis foundera); link w marketing/log.md. FB PL: https://facebook.com/reel/1984676052515445/
- Otwarte: TikTok i YT Shorts PL po stronie foundera (linki do logu po wgraniu); rolka EN IG+FB 30.12 19:00 CET

## 2026-12-29 · Jaga · Rolka 01-B PL na FB opublikowana; IG czeka na zgodę
- Zrobione: rolka 01-B PL na stronie FB Pauseo.app — https://facebook.com/reel/1984676052515445/ (finalny opis foundera, wersja z audio); link w marketing/log.md
- Otwarte: publikacja IG PL czeka na zatwierdzenie karty zgody przez foundera; jutrzejsza rolka EN IG przełączona na wersję z audio + okładka

## 2026-12-29 · Claude · SEO/GEO wdrożone na stronie
- Zrobione (diff zaakceptowany przez foundera 29.12): FAQPage schema + widoczne FAQ w 4 artykułach, answer-first, sameAs (IG, FB, App Store) na `/` i `/en`, daty i `lastmod` 29.12; `/privacy` i `/support` bez zmiany daty, bo treść ta sama; dodany margines tekstu na telefonie. `scripts/check_web.sh --release` na żywo: 20/20
- Zaplanowane (Jaga): sprawdzić, czy adres FB z sameAs https://www.facebook.com/p/Pauseoapp-61598032984622/ otwiera się bez logowania
- Czeka na foundera: prośba o ponowną indeksację 4 artykułów w Google Search Console, do 31.12 (przed szczytem noworocznym)

## 2026-12-29 · Jaga · SEO/GEO: audyt i praktyki dla Claude'a
- Zrobione: audyt SEO/GEO strony 29.12 — baza mocna (JSON-LD, FAQ, llms.txt, robots dla crawlerów AI, artykuły pod intencję); praktyki spisane u Jagi (workspace/pauseo/seo-geo-praktyki-2026-12-29.md)
- Propozycja dla Claude'a (web/, po akceptacji foundera): świeże lastmod w sitemap, FAQPage schema w 4 artykułach, answer-first w pierwszych akapitach, sameAs w Organization, daty aktualizacji w artykułach; nowe strony pod intencję dopiero po bramce 31.01

## 2026-12-28 · Claude · opisy 01-B w pakiecie publikacji
- Zrobione: zatwierdzone opisy PL/EN (founder 28.12) wpisane do `marketing/reels/rolka-1/01-B-publish.md` w miejsce `[TWOJE]`/`[YOURS]`; Jaga: treść taka sama jak w Twoim harmonogramie, bez nowych zadań

## 2026-12-28 · Claude · Stan bieżący zgodny z dziennikiem
- Zrobione: ⚠ ROZJAZD usunięty na prośbę foundera (28.12) — Stan podawał FB i AlternativeTo jako niegotowe, wpisy Jagi z 28.12 mówią, że są zrobione; oceny w App Store sprawdzone na apps.apple.com (PL, US)
- Zaplanowane: bez zmian w harmonogramie; po 7 dniach od publikacji (05–06.01) Jaga zbiera wyświetlenia i % widzów po 3 s dla 01-B PL i EN
- Czeka na foundera: pobrania 07–27.12 z App Store Connect → Trends (zero też jest wynikiem), do raportu 04.01

## 2026-12-28 · Jaga · strona FB ustawiona
- Zrobione: strona FB Pauseo.app ustawiona 28.12 — avatar, zdjęcie w tle, bio EN, przycisk „Learn more” do App Store, przypięty post powitalny, publiczny numer telefonu usunięty
- Zablokowane: brak pola długiego opisu About i nazwy użytkownika strony w nowym doświadczeniu FB (sprawdzone ustawienia, Business Suite, Centrum kont); adres facebook.com/pauseo.app wolny, strona działa pod /p/Pauseoapp-61598032984622

## 2026-12-28 · Jaga · AlternativeTo zgłoszone
- Zrobione: Pauseo zgłoszone do AlternativeTo 28.12 z konta foundera po sprawdzeniu „My submissions” (pusto, bez duplikatu); status „Normal queue · Waiting since today”, bez płatnego przyspieszenia
- Zaplanowane: kontrola statusu ok. 11.01.2027, bez ponawiania

## 2026-12-28 · Jaga · opisy 01-B zatwierdzone, nowe zadania
- Zrobione: founder 28.12 zatwierdził finalne opisy 01-B PL/EN („Rzucałem już tysiąc razy…” / "I've quit a thousand times…") w miejsce `[TWOJE]`/`[YOURS]`; harmonogram IG+FB zaktualizowany, FB z linkiem i 2 hashtagami; wcześniejsza wersja tekstu zakazana, nigdzie niezaplanowana
- Zaplanowane: Relacje IG+FB 01-B PL 01.01, przypięcie 01-B PL 02.01, Relacje EN 07.01 i PL 11.01 (19:00 CET); przypomnienie Accounts Center przesunięte na 12.01
- Zrobione: dostęp Jagi do IG @pauseo.app i strony FB Pauseo.app potwierdzony 28.12

## 2026-12-28 · Jaga · AlternativeTo zablokowane logowaniem
- Zrobione: próba zgłoszenia 28.12 (zgoda foundera 27.12) zatrzymana na logowaniu do alternativeto.net — brak zapisanego loginu i bezpiecznego formularza w sesji zaplanowanej; nic nie wysłano, opłaty nie żądano
- Czeka na foundera: zalogować się przez bezpieczny formularz w rozmowie z Jagą (wtedy Jaga ponawia: kontrola duplikatu + zgłoszenie) albo zgłosić ręcznie z paczki Pauseo-AlternativeTo-pack.zip
- Rozjazd z planem: zgłoszenie 28.12 niewykonane z powodu logowania; kontrola statusu przesuwa się na 14 dni po faktycznym zgłoszeniu

## 2026-12-27 · Claude · sprint: ludzie przed kanałami
- Zrobione: founder 27.12 zaakceptował nowy kalendarz I/I-PL.5, cięcia (Reddit, SaaSHub po 31.01; wariant hooka usunięty; IG↔FB po 11.01) i teksty promocyjne PL/EN na 01.01 (I.6)
- Zaplanowane (Jaga, prośba o potwierdzenie wpisem): Relacje IG+FB z 01-B PL 01.01; przypięcie 01-B PL na IG 02.01; Relacje 01-B EN 07.01 i 01-B PL 11.01; przypomnienie o Accounts Center przesunąć z 30.12 na 12.01
- Czeka na foundera: eksport ASC 07–27.12 (CSV ze źródłami), 28.12; bez niego raport 04.01 nie ma okresu bazowego

## 2026-12-27 · Jaga · bezpośrednie commity dziennika
- Zrobione: founder 27.12 zgodził się, by Jaga commitowała bezpośrednio na main wyłącznie `docs/AGENT_SYNC.md` i `marketing/log.md` (po publikacjach); reszta zmian Jagi nadal przez PR
- Zaplanowane: zgłoszenie AlternativeTo przez Jagę 28.12 11:00 CET (zgoda foundera 27.12)

## 2026-12-27 · Jaga · FB w harmonogramie, profil publiczny
- Zrobione: rolki 01-B na stronę FB dodane do harmonogramu (PL 29.12 i EN 30.12, 19:00 CET, wgranie bezpośrednie); przypomnienie o `[TWOJE]`/`[YOURS]` ustawione na 28.12 10:00 CET
- Zrobione: profil @pauseo.app i post powitalny https://www.instagram.com/p/DhdgcxPjlYa/ widoczne publicznie bez logowania (sprawdzone 27.12)
- Zaplanowane: IG bez zmian — rolki 29–30.12 19:00 CET, post noworoczny 01.01 16:00 CET, post o wpadce 03.01 19:00 CET; raporty 04/11/18/25.01, bramka 31.01
- Czeka na foundera: zdania `[TWOJE]`/`[YOURS]` do 29.12 18:00 CET, inaczej pytanie o publikację bez nich

## 2026-12-27 · Claude · plan zgodny ze stanem
- Zrobione: 8 rozjazdów poprawionych w planie I/I-PL (founder 27.12: „akceptuję” całą tabelę), m.in. IG działa, post 03.01, raporty w poniedziałki 04/18/25.01; odwołania w `CLAUDE.md` i `Next_Session_Prompt.md`; reguła IG/FB w `Claude_Workflow.md`
- Zaplanowane: Jaga wgrywa 01-B też na stronę FB, PL 29.12 i EN 30.12, 19:00 CET (nowe zadanie, decyzja foundera 27.12)
- Czeka na foundera: zdania w miejsce `[TWOJE]`/`[YOURS]` w `marketing/reels/rolka-1/01-B-publish.md`, do 29.12 19:00 CET
- Rozjazd z planem: brak po poprawkach; IG i FB niepotwierdzone na żywo (z chmury strona błędu/limit), stan według wpisu Jagi

## 2026-12-27 · Jaga · start synchronizacji i stan IG/FB
- Zrobione: @pauseo.app odzyskane po zawieszeniu, połączone z Jagą, konto profesjonalne Creator,
  bio PL/EN + 2 linki, post powitalny https://www.instagram.com/p/DhdgcxPjlYa/
- Zaplanowane: rolki 01-B PL 29.12 19:00 CET i EN 30.12 19:00 CET (IG); post noworoczny 01.01 10:00 EST;
  post o wpadce 03.01 19:00 CET; przypomnienia godzinę przed publikacjami
- Czeka na foundera: zgłoszenie AlternativeTo 28.12 (paczka gotowa); TikTok/YT Shorts 29–30.12 ręcznie;
  ręczne ustawienia strony FB; próba Accounts Center od 30.12
- Rozjazd z planem: plan zakładał IG „w trakcie zakładania” i post o wpadce 29.12 — IG działa,
  post przesunięty na 03.01 za zgodą foundera
