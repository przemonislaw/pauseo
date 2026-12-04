#!/usr/bin/env bash
# captions.sh video.mp4 [lang=pl]  -> video.srt next to the video (short, word-split cues). Local only.
set -euo pipefail
in="$1"; lang="${2:-pl}"
WCLI=$(command -v whisper-cli || command -v whisper-cpp)
MODEL="${CONTENT_KIT_MODELS:-$HOME/.cache/content-kit}/${CONTENT_KIT_MODEL:-ggml-medium.bin}"
base="${in%.*}"; wav="$(mktemp -t ckaudio).wav"
ffmpeg -hide_banner -loglevel error -y -i "$in" -ar 16000 -ac 1 -c:a pcm_s16le "$wav"
"$WCLI" -m "$MODEL" -l "$lang" -f "$wav" -osrt -of "$base" -ml 24 -sow >/dev/null 2>&1
rm -f "$wav"; echo "$base.srt"
