# Current State — pauseo.app

Last updated: 2026-11-22

## Product canon

- iOS / SwiftUI app for quitting smoking, vaping or nicotine.
- Niche: craving intelligence + micro-habit replacement.
- Low cognitive load.
- Relapse recovery without shame.
- Trigger intelligence later, not now.
- Privacy-by-design.
- No backend at this stage.
- No auth.
- No analytics.
- No AI coach.
- No HealthKit.
- No medical advice.
- No NRT / medication dosing.

## Current product decision

Home is not a dashboard.
Home is an emergency screen.

Current Home contains only:
- Primary CTA: "Mam craving teraz"
- Secondary action: "Zdarzył mi się slip" (was "Miałem slip"; changed 2026-11-20 to be gender-neutral)
- Tertiary link: "Prywatność i dane" (opens PrivacySafetyView as a sheet)

## Onboarding

**Single screen (2026-11-20).** `OnboardingFlowView` shows one welcome screen: title, body, privacy line ("Bez konta. Twoje dane zostają w telefonie." / "No account. Your data stays on your phone.") and one CTA that calls `appState.completeOnboarding()` and opens Home.

- The previous nicotine type, goal mode, main trigger and reminders screens were removed: their answers were held only in `@State` and never stored or used, and the reminders screen had two buttons doing the same thing.
- `UserPreferences`, `NicotineType`, `GoalMode` model types are kept unchanged for future, in-context use. No data migration needed (nothing was stored).
- Rationale and the rule for re-introducing questions: `docs/Product_MVP.md` → Onboarding, `docs/Inspiration_Onboarding_Reels.md`.

## Craving flow order

**Help first, ask later (2026-11-20).** `CravingFlowView` order: grounding ("Pause for a moment" → "Help me now") → micro-action → invitation to the guided 2-minute loop → (loop → outcome → optional second round) → **trigger question** ("What triggered the craving?", optional) → completion.

- Previously the trigger question came right after "Help me now", before any help. It now comes last on every path, including when the guided loop is declined.
- The `CravingEvent` is created when the micro-action is confirmed (as before) and marked `completed` when the support part ends, before the trigger question; the trigger is written by a final upsert. Dismissing the sheet on the trigger step keeps a completed event with `trigger == nil`.
- Away-from-phone micro-actions ("Wyjdź na 2 minuty", "Napisz do kogoś", listed in `awayFromPhoneActions`) get a different invitation copy: "Go ahead, do it now. I'll be here." / "When you're back, you can stay with me for 2 more minutes. Or end here." (PL in the catalog). Buttons and logic are unchanged; the stored `action` value is unchanged. Other actions, or no action selected, keep the original "Stay with me for 2 more minutes?" copy.
- The "Napisz do kogoś" micro-action is labelled "Napisz komuś: „co u Ciebie?”" / "Text someone: “how are you?”" in both the craving and slip flows (catalog translation of the stored key): a ready-made message removes two decisions (who, what) and needs no disclosure of quitting or of a slip. The stored value is unchanged.
- **Guided breathing (2026-11-20):** choosing "Weź 5 spokojnych oddechów" (label "5 oddechów: wdech na 4, wydech na 6") opens `BreathingStep` before the invitation: 5 cycles of 4 s in / 6 s out (~50 s), wall-clock based (`TimelineView`), circle scaling with the breath, seconds countdown, "N breaths left" / "Last breath", "Skip breathing". Reduce Motion: static circle, text and counter only. No new stored fields; the stored action is unchanged.
- **Copy pass (2026-11-20):** micro-action labels made concrete (see `docs/Product_MVP.md` → Step 2); "Co odpaliło craving?" → "Co uruchomiło craving?"; completion "To wystarczy na teraz." + "Jedna mała akcja się liczy. Jeśli ochota wróci, po prostu tu wróć."; "Wróć do Home" → "Wróć na start"; slip: "Co działo się tuż przed?", "Schowaj nikotynę w innym pokoju", "Następna godzina bez nikotyny" (EN no longer says "Start again"). New trigger/context option "Kawa" / "Coffee" (`TriggerCategory.coffee`, slip contexts); backward compatible, old events unaffected.
- **Completion screen (2026-11-20):** after "didNotSmoke"/"postponed" it shows "Cravings you've got through so far: N" (never decremented; cleared only by delete-all). After "didNotSmoke" it requests the system App Store rating prompt once per install (`@AppStorage("reviewPromptShown")`, `requestReview`, 1.5 s delay). Nothing is shown or asked after "smoked" or when the loop was declined. Note: the rating prompt never appears in TestFlight builds, by Apple's design.
- **Copy pass 2 (2026-11-20), "say what happens next":** Home body "Nie musisz ogarniać całego dnia. Jedno dotknięcie i przejdziemy przez najbliższe minuty."; grounding "Ta ochota zwykle trwa tylko kilka minut. Wybierz jedną małą akcję na najbliższą minutę." (NHS: "Cravings usually only last a few minutes"); guided-loop invitation "Co 10 sekund pokażę Ci krótką podpowiedź. Bez presji — możesz zakończyć w każdej chwili."; onboarding body "Gdy przyjdzie ochota zapalić, przeprowadzę Cię przez najbliższe minuty: jedna mała akcja, oddech, krótkie podpowiedzi."; slip completion adds "Jeśli ochota wróci, wróć tu."
- **Onboarding copy (2026-11-21, reel 3 "simple beats cute"):** PL title "Pomoc na moment cravingu." → "Pomoc, gdy chce Ci się zapalić." (same as the App Store subtitle, ADR-017; no "craving" jargon); PL CTA "Zacznij spokojnie" → "Zaczynamy". EN unchanged.
- **Support cards (2026-11-20):** two vague cards replaced by tasks — `action-locate-urge` ("Zauważ, gdzie w ciele czujesz tę ochotę…") and `action-rate-urge` ("Oceń tę ochotę od 1 do 10…"); now 5 action cards out of 15. Three body-effect cards made concrete with figures verified on 2026-11-20 against their own sources: heart rate and blood pressure within ~20 minutes (WHO), taste and smell after ~2 days / 48 hours (NHS), carbon monoxide halved after ~8 hours (NHS). Card ids are not persisted, so renaming is safe.
- **Observation from TestFlight 1.0.0 (1), 2026-11-21:** "Kończę na teraz" on the 2-minute invitation (`onDecline`) skips the outcome question, so no outcome is stored and the survived-cravings line is not shown; the same label inside the loop leads to the outcome question and the line is shown. By design (we do not claim an outcome we do not know; QA section 20), but the same label behaves differently. Not changed in 1.0.0. Ask beta testers; candidate v1.0.1: ask the outcome after decline too, or rename the invitation button.
- Expected trade-off: fewer events with a trigger (users who leave early never see the question), in exchange for less friction at peak craving. Watch this in beta.

## Local persistence state

`EventStore` now persists completed craving and slip events locally.

- Storage: UserDefaults JSON only — no backend, no SwiftData, no CoreData.
- Stored events are not shown as history, statistics, or charts — no progress/trigger intelligence UI exists yet. **One deliberate exception (2026-11-20):** the craving completion screen shows a single never-resetting line "Przetrwane cravingi do tej pory: N" after a didNotSmoke/postponed outcome (`EventStore.survivedCravingCount`).
- `EventStore.deleteAll()` is accessible from PrivacySafetyView — users can delete all local data.
- Progress view and trigger intelligence UI remain deferred and are not implemented.
- Daily check-in remains deferred and is not implemented.
- `EventStore.upsert(_:)` allows a `CravingEvent` to be created once and updated in place by `id` as the craving flow progresses. This exists so that abandoning the guided 2-minute loop mid-session (e.g. swiping the sheet away) still leaves an accurate partial record instead of no record at all.

## Guided 2-minute craving loop with support cards

**Implemented.**

After the micro-action step in `CravingFlowView`, the user is invited to stay for a guided 2-minute sequence ("Zostań ze mną jeszcze 2 minuty") instead of the flow ending immediately.

- During the round, one short local support card is shown at a time, rotating approximately every 10 seconds, with a visible countdown/progress bar. The round is wall-clock based (`TimelineView`), so backgrounding the app does not desync the timer; on return, the card shown matches actual elapsed time rather than restarting.
- Support card content lives in `Pauseo/SupportCards/support_cards.json` (15 Polish-language cards bundled with the app, no network, no remote config), decoded via `SupportCard`/`SupportCardLibrary`. Each card has an `id`, `category` (`normalization` / `fact` / `bodyEffect` / `action` / `perspective`), `text`, and optional `sourceLabel`/`sourceURL` for factual claims (WHO/NHS/NCI-style sources).
- If the bundled JSON is missing, malformed, or empty, `SupportCardLibrary` falls back to a small built-in set of safe, non-medical cards instead of crashing. No logging or remote reporting of this fallback is added.
- The card sequence for a round is built once when the round starts: up to 12 unique cards, shuffled, with a best-effort pass to avoid two adjacent cards from the same category. A second round (if started) prioritizes cards not shown in round 1. No per-card view, order, or engagement is persisted — only evidence that a guided round happened.
- The user can decline the invitation or exit the loop early at any point via a low-emphasis "Kończę na teraz" control — never gated or hidden.
- After a round (finished fully or exited early), the user is asked one outcome question: "Nie zapaliłem/am" / "Odłożyłem/am decyzję" / "Zapaliłem/am".
- A second round is offered only when the first round's outcome is "Odłożyłem/am decyzję", and at most once. After the second round, the outcome question is shown again with no further round offered.
- Every path ends on the same existing, neutral `CompletionStep` — copy does not vary by outcome.
- `CravingEvent` gained five optional fields to record this without a new persistence key: `guidedLoopStarted`, `guidedLoopCompleted` (true if at least one round ran the full 2 minutes), `guidedLoopOutcome` (most recent outcome), `guidedLoopSecondRoundStarted`, `guidedLoopDurationSeconds` (saved as `120` when a round starts). Old stored events decode unaffected since the new fields are optional.
- No summaries, history, or statistics are shown anywhere — this only preserves evidence for later product decisions, per the same rule as existing craving/slip events.
- Card text changes with no explicit animation/transition, so Reduce Motion needs no special handling. The visible card carries `.accessibilityAddTraits(.updatesFrequently)` so VoiceOver does not auto-announce it every ~10 seconds. This has been verified on a physical device, including VoiceOver and Reduce Motion behaviour (see `docs/QA_Checklist_v0.1.md` section 14, Pass).

## Visual system

**Implemented.**

A visual design pass (warm ivory background, deep indigo primary action color, selection chips with a checkmark in addition to color fill) was designed and reviewed in a Stitch MCP project ("pauseo — iOS MVP"), then applied to the real screens: Home, Onboarding, CravingFlow, SlipRecovery, Privacy.

- `Pauseo/DesignSystem/Colors.swift` defines adaptive color tokens (`pauseoBackground`, `pauseoPrimary`, `pauseoTextPrimary`, `pauseoTextSecondary`, `pauseoSurface`, `pauseoBorder`, `pauseoNeutralAction`). Light mode uses the reviewed palette; dark mode intentionally reproduces the exact system colors the app used before this file existed (no dark mode was designed or reviewed).
- Selection chips (`OptionChip`/`CravingChip`/`SlipChip`) now show a checkmark on the selected option, not just a color fill, per `docs/UX_Principles.md`'s "no interaction dependent only on color" accessibility principle.
- Progress/DailyCheckIn placeholders were left untouched (disconnected, out of scope per the same rule as elsewhere in this file).
- Verified: `xcodegen generate`, Debug and Release builds (Simulator) succeed with no new warnings; Home screen visually confirmed on an iOS Simulator in both light and dark mode. The chip/checkmark screens were verified by code review against the approved Stitch mockups, not a live on-device screenshot — this environment has no UI-tap automation (no idb/XCUITest harness) to navigate there non-interactively.

## Privacy & Safety screen

**Implemented.**

`PrivacySafetyView` is accessible from HomeView as a tertiary sheet ("Prywatność i dane").

It covers:
- what is stored locally (craving events, slip events),
- that there is no account and no backend,
- how to delete all local data (`EventStore.deleteAll()`),
- a medical disclaimer consistent with `docs/Privacy_Safety.md`.

It does not show statistics, event history, trigger insights, charts, or dashboard content.

## PL/EN localization

**Implemented. Verified on a physical device in both Polish and English — see `docs/QA_Checklist_v0.1.md` section 15 (Pass).**

Full PL/EN localization, per ADR-011's update, covers onboarding, Home, the full craving flow (including the guided loop invitation/outcome/second-round copy and all support cards), slip recovery, Privacy & Safety (including the delete-data alert), and the disconnected `DailyCheckInView`/`AppProgressView` placeholders.

- Mechanism: a single native String Catalog, `Pauseo/Localizable.xcstrings`, source language English, with full English and Polish translations. `project.yml` sets `options.developmentLanguage: en` and declares `CFBundleLocalizations: [en, pl]` on the target's generated Info.plist (xcodegen does not infer this automatically from the catalog alone — without it the device/simulator language override is ignored and the app always renders in English). Unsupported device languages fall back to English, matching the catalog's source language.
- Static, non-data UI copy (titles, instructions, buttons, alerts) was changed from Polish literals to English literals in the Swift source — these English strings are the catalog keys, with Polish translations added in the catalog.
- Data-backed strings — `NicotineType`/`GoalMode`/`TriggerCategory` `rawValue`s, the literal micro-action/context/recovery-action option arrays in `CravingFlowView` and `SlipRecoveryView`, and `support_cards.json` card `text` — were **not** changed. They remain the exact Polish values already used as stored data (`CravingEvent.trigger`/`.action`, `SlipEvent.context`/`.recoveryAction`). Their on-screen presentation is localized separately, by wrapping the stored Polish string in `LocalizedStringKey(...)` at the display call site (e.g. the shared `OptionChip`/`CravingChip`/`SlipChip` views, and the guided-loop card `Text`), which performs a runtime catalog lookup keyed by that Polish text. This means a craving logged while the device is set to English still writes the same Polish trigger/action string as before — only the label shown to the user differs.
- `support_cards.json` itself is unchanged in structure and still ships one file with 15 Polish-language cards; only the `body-heart-rate` card's `sourceLabel`/`sourceURL` were corrected to WHO's smoking-cessation health-benefits page (per approved scope), since the NHS homepage it previously cited does not specifically support the heart-rate/blood-pressure claim. Card `sourceLabel`/`sourceURL` are still not rendered anywhere in the UI.
- No account, backend, sync, remote content, or in-app language-switcher setting was added. Language selection is the standard iOS per-app mechanism (Settings → Pauseo → Language).
- Verified: `xcodegen generate`, Debug and Release builds (iOS Simulator destination) both succeed with no new warnings; the built app bundle contains `en.lproj/Localizable.strings` and `pl.lproj/Localizable.strings` (111 keys each); a Simulator smoke test confirmed the app actually renders in Polish and English depending on the device language and falls back correctly. Full manual QA (real device, all flows, both languages, accessibility, VoiceOver, Reduce Motion, language switching, fallback) has passed — see `docs/QA_Checklist_v0.1.md` section 15.

## Release readiness (Phase 3: **released 2026-12-07**)

**2026-12-07: 1.0.0 (2) live in the App Store** (`https://apps.apple.com/app/id6834943400` returns 200, title "Pauseo: Quit Smoking & Vaping"). Launch web changes (`release-web`) merged to `main` the same day; `scripts/check_web.sh --release`: 0 failures (the check no longer flags dated "Updated 2 December 2026" lines as pre-launch wording). Next: invitations from `marketing/recruitment.md`, talks after about a week of use, beta report 19.12.

Packaging, signing and compliance (no feature work). Status 2026-12-02:

Done:
- App ID `app.pauseo`; App Store Connect record "Pauseo: Quit Smoking & Vaping". **Primary Language English (U.S.)** with Polish and English (U.K.) localizations (ADR-016 update 2026-11-30).
- `DEVELOPMENT_TEAM` = `36WKZ8Q4L5`, `CODE_SIGN_STYLE: Automatic`, `TARGETED_DEVICE_FAMILY` = `1` (iPhone only, ADR-012).
- `MARKETING_VERSION` = `1.0.0`, **`CURRENT_PROJECT_VERSION` = `2`** (increase with every upload).
- `Pauseo/PrivacyInfo.xcprivacy` and `ITSAppUsesNonExemptEncryption: false` (ADR-013). App icon and launch screen.
- Build 1.0.0 (1) uploaded 2026-11-21; **build 1.0.0 (2) uploaded 2026-11-29** (filling circle in the 2-minute round, rising triple-tap haptic, ring and checkmark on the completion screen after a good outcome; QA 14b/20b passed on device). Warning 90725 (SDK iOS 26.5; Xcode 27 required from 04.2027) is informational: build v1.1 with the new Xcode.
- App Store Connect complete (2026-11-30): listing PL/EN (`docs/AppStore_Listing_v1.0.md`), 6 screenshots per language (1206×2622, `docs/assets/appstore/`), Free, 174 countries without mainland China, Mac and Vision Pro off, App Privacy "Data Not Collected", age rating 13+ (12+ in some regions), category Health & Fitness / Lifestyle, declared not a regulated medical device, sign-in not required, reviewer notes, **Manual release**.
- External TestFlight: the 2026-11-30 note that Beta App Review was submitted was wrong. **Group `BetaPauseoGroup` created and build 1.0.0 (2) sent to Beta App Review on 2026-12-02** (What to Test in EN and PL); public link created (URL kept out of the repo), joinable only after approval. Founder tested build 2 with friends.
- **App Review:** 1.0.0 (2) submitted 2026-11-30 01:38 CET; rejected 03:33 CET under Guideline 2.1 (Information Needed, no app defect reported). Six requested items answered in the thread and in App Review Information > Notes (recording on iPhone 18 Pro, iOS 27.2). **Same build resubmitted 2026-12-02 00:51 CET** (submission ID `156e6a10-2945-426c-a904-467a4e5dcb86`). **Approved (~2026-12-03): status "Pending Developer Release"**, Manual release; the founder chooses the release day.

Still to do (dates and owners: `docs/Next_Session_Prompt.md`, top section):
- Wait for review; on rejection, answer or fix and resubmit.
- After approval: website release changes, then manual release (recommended early December).
- Beta conversations with the goal and thresholds in `docs/Launch_Plan_v0.1.md` section D1.

## Website, email, SEO (2026-11-21/22)

Not part of the app bundle. Lives in `web/` in this repo.

- **Site:** `pauseo.app` (static HTML/CSS, Vercel project `pauseo-web`, Root Directory `web`, auto-deploy from `main`). Pages: `/`, `/privacy`, `/support` and `/en/...`. Light only (founder decision). No cookies, no analytics, no external fonts. Phone frames are CSS mockups using real app strings.
- **DNS (GoDaddy):** A `@` = `216.198.79.1`, CNAME `www` to the Vercel target, `www` redirects to the apex. After any DNS change verify on the authoritative server (`dig ... @ns19.domaincontrol.com`), not on 8.8.8.8 or 1.1.1.1.
- **Email:** `support@pauseo.app` works through ImprovMX (free plan, receive only, forwards to the founder's private Gmail; MX mx1 10 / mx2 20 and SPF TXT, `_dmarc` untouched). Gmail filter "never send to spam" added 2026-11-22.
- **SEO shipped:** canonical and hreflang (pl/en/x-default), OG/Twitter with `og-image.png`, JSON-LD (Organization, WebSite, MobileApplication, FAQPage; Article and BreadcrumbList on content pages), `robots.txt` (AI crawlers allowed), `sitemap.xml`, `llms.txt`, `vercel.json`.
- **Content pages:** `/co-robic-gdy-chce-sie-zapalic` and `/en/what-to-do-when-you-want-to-smoke` (7 steps, NHS/NCI/WHO sources, no doses or medication). Author line: "twórca Pauseo" (founder decision 2026-11-21).
- **Decision 2026-11-22:** the "what happens in the body after quitting" section (WHO/NHS) stays on educational pages only, with sources. No health figures in the listing, ads or video.
- **Search engines (2026-12-02):** Google Search Console domain property `pauseo.app` verified by DNS TXT (`google-site-verification`, keep the record; it sits next to the ImprovMX SPF TXT). `sitemap.xml` submitted: Success, 8 pages discovered. URL Inspection: `/`, `/en`, `/co-robic-gdy-chce-sie-zapalic`, `/en/what-to-do-when-you-want-to-smoke` all "URL is on Google" (indexed before any manual request; Breadcrumbs valid). Bing Webmaster Tools: site imported from GSC, sitemap submitted manually.
- **Third content page (2026-12-02):** `/ile-trwa-glod-nikotynowy` and `/en/how-long-do-nicotine-cravings-last` (founder's own first-person text, NHS/HSE/NCI sources, author "twórca Pauseo" without a name by founder decision). Linked from the 7-step pages and the home footers; in `sitemap.xml` and `llms.txt`.
- **Open:** backlinks, Smart App Banner and App Store link after launch, "what to do after a slip" page after the third page is indexed. Founder idea (deferred): user stories on the site, conditions in `docs/Launch_Plan_v0.1.md` section F.

## Recommended next step

No app feature is locked as the next step. Version 1.0.0 (2) is in App Review (resubmitted 2026-12-02). Until launch the work is review follow-up, website release changes, external beta conversations and marketing (`docs/Next_Session_Prompt.md`, `docs/Launch_Plan_v0.1.md`). New app scope only after beta feedback and with explicit founder approval.

Candidates after QA:
- Progress / top trigger summary — EventStore has data but no UI reads it yet.
- Daily check-in — P1 in backlog, not yet started.

Do not start Progress or trigger intelligence without an explicit product decision. Those features carry dashboard risk.

## Deferred

- Daily check-in
- Trigger screen
- Progress dashboard
- Habit tracker
- Analytics
- Backend

## Completed commits

### docs: align documentation with MVP skeleton phase

Summary:
- Documentation aligned with MVP skeleton.
- Commit discipline added.
- ADR-011 added: Polish v0.1, bilingual later.
- .gitignore updated.

### ux: simplify home as craving-first entry point

Summary:
- Home simplified to craving-first rescue screen.
- Check-in, triggers and progress removed from Home.
- Placeholder views retained.

### docs: capture current state and AI-assisted project lens

Summary:
- docs/Current_State.md added as required reading before implementation.
- docs/AI_Assisted_Project_Lens.md added: PMI-CPMAI as learning/governance lens only.
- CLAUDE.md updated: Current_State.md added to source-of-truth list.

### feat: implement onboarding UI flow without persistence

Summary:
- OnboardingFlowView.swift replaced with 5 real screens.
- Welcome, nicotine type, goal mode, main trigger, notifications.
- All selections held in @State only — no new persistence added.
- Existing onboardingCompleted flag in AppState unchanged.

### feat: implement craving flow UI-only

Summary:
- CravingFlowView.swift replaced with 4-screen flow.
- Grounding, trigger selection, micro-action selection, completion.
- All state held in @State only — no new persistence added.
- HomeView already connected via sheet — no changes to HomeView.

### feat: implement slip recovery UI-only

Summary:
- SlipRecoveryView.swift replaced with 4-screen flow.
- Shame reduction, context selection, recovery action, completion.
- All state held in @State only — no new persistence added.
- HomeView already connected via sheet — no changes to HomeView.

### feat: add local persistence for craving and slip events

Summary:
- EventStore.swift added: local ObservableObject store managing craving and slip event arrays.
- CravingEvent and SlipEvent structs added: Codable, stored as JSON in UserDefaults.
- CravingFlowView and SlipRecoveryView updated to call EventStore on completion.
- Persistence is local-only UserDefaults JSON — no backend, no SwiftData, no CoreData.
- Stored events are not yet displayed in any UI view.

### feat: add privacy and safety screen

Summary:
- PrivacySafetyView.swift added: explains local storage, no account/backend, delete option, medical disclaimer.
- EventStore.deleteAll() added: clears both in-memory arrays and removes both UserDefaults keys.
- HomeView updated: tertiary "Prywatność i dane" button opens PrivacySafetyView as a sheet.
- No statistics, event history, charts, or trigger insights on this screen.

### chore: regenerate project.pbxproj after adding PrivacySafetyView

Summary:
- xcodegen generate run after adding Pauseo/Privacy/PrivacySafetyView.swift.
- New group, file reference, and build file added for PrivacySafetyView.swift.
- No other project changes.

### feat: switch guided craving loop to 2 minutes with local support cards

Summary:
- Guided loop shortened from 3 minutes to 2 minutes; all user-facing copy updated.
- `SupportCard`/`SupportCardCategory` model and `SupportCardLibrary` loader/sequencer added.
- `support_cards.json` (15 Polish cards, sourced) bundled locally; safe fallback if missing/malformed/empty.
- `GuidedLoopStep` now rotates one support card every ~10 seconds instead of 3 fixed 60-second stages.
- `CravingEvent` gained optional `guidedLoopDurationSeconds`, saved as 120.
- No new persistence of card views/order; no network, settings, or personalization added.

### chore: regenerate project.pbxproj after adding SupportCards

Summary:
- xcodegen generate run after adding Pauseo/SupportCards/ (SupportCard.swift, SupportCardLibrary.swift, support_cards.json).
- New group, file references, and build/resource files added.
- Confirmed support_cards.json is present in Copy Bundle Resources.

## Workflow rule

Claude Code must:
1. Read this file before planning.
2. Propose a small plan.
3. Wait for approval.
4. Change only files required by the approved scope.
5. Avoid adding new features unless explicitly approved.
