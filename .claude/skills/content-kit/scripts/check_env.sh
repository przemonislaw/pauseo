#!/usr/bin/env bash
# Checks local tools for content-kit. Prints the install command if anything is missing. Installs nothing.
missing=()
command -v ffmpeg >/dev/null || missing+=(ffmpeg)
command -v ffprobe >/dev/null || missing+=(ffprobe)
WCLI=$(command -v whisper-cli || command -v whisper-cpp || true)
[ -z "$WCLI" ] && missing+=(whisper-cpp)
MODEL_DIR="${CONTENT_KIT_MODELS:-$HOME/.cache/content-kit}"
MODEL="${CONTENT_KIT_MODEL:-ggml-medium.bin}"
if command -v ffmpeg >/dev/null && ! ffmpeg -hide_banner -filters 2>/dev/null | grep -q ' subtitles '; then
  echo "ffmpeg found but without libass (subtitles filter). Reinstall: brew reinstall ffmpeg"
fi
if [ ${#missing[@]} -gt 0 ]; then
  echo "MISSING: ${missing[*]}"
  echo "Install (one time):  brew install ffmpeg whisper-cpp"
fi
if [ ! -f "$MODEL_DIR/$MODEL" ]; then
  echo "MISSING MODEL: $MODEL_DIR/$MODEL (~1.5 GB for medium; good for Polish)"
  echo "Download (one time): mkdir -p \"$MODEL_DIR\" && curl -L -o \"$MODEL_DIR/$MODEL\" https://huggingface.co/ggerganov/whisper.cpp/resolve/main/$MODEL"
fi
[ ${#missing[@]} -eq 0 ] && [ -f "$MODEL_DIR/$MODEL" ] && echo "OK: ffmpeg, whisper ($WCLI), model $MODEL"
exit 0
