---
name: verify
description: "Sprawdza zmianę w Pauseo: testy logiki, build i przejście głównych flow w symulatorze, PL i EN. Użyj przed zgłoszeniem każdej zmiany w kodzie aplikacji lub tekstach; nie dla samych dokumentów."
---

1. `swift test`
2. `xcodebuild -project Pauseo.xcodeproj -scheme Pauseo -destination 'generic/platform=iOS Simulator' CODE_SIGNING_ALLOWED=NO build`
3. Jeśli masz symulator (Mac): zainstaluj aplikację i przejdź, po polsku i po angielsku:
   - onboarding → Home (dokładnie trzy akcje),
   - craving: mikro-akcja → pętla 2 min → wynik → trigger → zakończenie,
   - slip od początku do końca,
   - Prywatność i dane → usuń wszystko.
   Sprawdź też to, co dotyka zmiana, z `docs/QA_Checklist_v0.1.md` (tryb ciemny, duży Dynamic Type).
4. Spróbuj zepsuć zmianę: zamknij arkusz w połowie, przejdź w tło w trakcie pętli, uruchom ponownie.
5. Napisz, co uruchomiłeś i co wyszło. Rozdziel: sprawdzone automatycznie, sprawdzone w symulatorze, niesprawdzone. Bez Maca punkty 2–4 są niesprawdzone.
