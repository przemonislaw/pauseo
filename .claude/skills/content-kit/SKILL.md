---
name: content-kit
description: Short-video production kit for promoting the user's projects (IG Reels, TikTok, YouTube Shorts). Use when the user asks for a reel/short/video script, captions, subtitles, cutting or assembling a vertical video, platform descriptions or hashtags, a claims check of marketing copy, or says "content-kit" / "/content-kit". Works from the project's marketing/brief.md. Recording and publishing stay manual; this kit does everything in between, locally.
---

# content-kit: from idea to ready-to-post vertical video

The founder records (face + screen) and presses "publish". Everything in between is this kit: script, edit, burned-in captions, per-platform copy, claims check, log entry. All processing is local (ffmpeg, whisper.cpp); nothing is uploaded anywhere.

## 0. Before anything

1. Find the project brief: `marketing/brief.md` in the project root. If missing, create it from `templates/brief.md` (this skill's folder) by asking the user only for what the repo docs don't already answer, then stop for approval.
2. Read the project's own rules (CLAUDE.md, ADRs, marketing plan, claims policy). Project rules override this skill.
3. Run `scripts/check_env.sh`. If tools are missing, show the one install command it prints and wait. Never install without the user's OK.

## 1. Script (`marketing/reels/<slug>/script.md`)

- 15–25 s, vertical 9:16. Hook in the first second (face, one sentence). Then demo (screen recording) or story. Then CTA ("link w bio").
- Table: `Czas | Obraz | Mowa / tekst na ekranie`.
- Spoken text in the founder's own voice (see memory/feedback about their voice). Never invent their experience; leave `[TWOJE]` where only they can speak.
- Mark anything to verify `[DO WERYFIKACJI]`.
- Add recording instructions: what to film, in what order, file names, where to drop them (`~/Downloads/<project>-<slug>/`).

## 2. Edit (after the user drops raw files)

Work in a scratch folder, never inside the repo (video files stay out of git). Steps:

1. `scripts/normalize.sh in.mov out.mp4` for every clip → 1080×1920, 30 fps, H.264, AAC 48 kHz (screen recordings are scaled to fit with a background pad).
2. Trim / speed up with ffmpeg as the script needs (e.g. a 2-minute screen sequence → `setpts=PTS/8`, mute or keep audio as stated). Show the planned cuts as a short list before rendering.
3. `scripts/concat.sh out.mp4 a.mp4 b.mp4 ...` to join normalized clips.
4. `scripts/captions.sh video.mp4 <lang>` → `video.srt` (whisper.cpp, short word-split segments).
5. **Correct the .srt against the script**: fix every misheard word, keep timings. Max ~4 words per cue. Product names spelled exactly.
6. `scripts/burn_captions.sh video.mp4 video.srt final.mp4` → captions burned in (white, black outline, lower third, safe from platform UI).
7. Extract 3 frames (`ffmpeg -ss <t> -frames:v 1`) and look at them to check framing and caption placement before handing over.

## 3. Platform copy (`marketing/reels/<slug>/copy.md`)

- **Instagram:** 1–3 short sentences + CTA "link w bio" + 3–5 hashtags.
- **TikTok:** shorter, neutral wording (brief may list words that hurt reach), 3–5 hashtags.
- **YouTube Shorts:** title ≤ 60 characters that reads as a search query, 1-line description with the site link.
- Language = the brief's audience language (one file per language if two).

## 4. Claims check (always, before handing over)

Check script, captions, on-screen text and copy against:
- the brief's "Zakazane / Never" list,
- generic red flags: efficacy promises ("rzucisz", "skuteczne", "gwarantuje", "clinically", "proven", "I quit thanks to"), health or medical numbers in marketing, medication or dosing, competitor names, fear appeals, shame language, fake reviews or numbers.
Report: `OK` or a table `Fragment | Problem | Proposed fix`. Never silently soften the founder's words; propose.

## 5. Hand-over and log

- Give the user: path to `final.mp4`, the copy blocks ready to paste, a 3-step publish checklist (IG → TikTok → YT Shorts, same file).
- Append a line to `marketing/log.md`: `date | slug | hook | platforms | links (filled by user) | notes`.
- Remind the weekly heartbeat (did every scheduled post actually go live?) if the project's plan has one.

## Out of scope unless the project's plan says otherwise

Automatic publishing, platform APIs, AI avatars or synthetic voices, paid promotion, buying views or reviews.
