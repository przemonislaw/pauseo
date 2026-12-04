#!/usr/bin/env bash
# burn_captions.sh video.mp4 captions.srt out.mp4 [font="Helvetica Neue"]
set -euo pipefail
abs() { mkdir -p "$(dirname "$1")"; echo "$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"; }
in=$(abs "$1"); srt=$(abs "$2"); out=$(abs "$3"); font="${4:-Helvetica Neue}"
style="FontName=${font},FontSize=13,Bold=1,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,BorderStyle=1,Outline=2,Shadow=0,Alignment=2,MarginV=70"
# run from the srt folder so the subtitles filter gets a path without special characters
cd "$(dirname "$srt")"
ffmpeg -hide_banner -loglevel error -y -i "$in" -vf "subtitles=$(basename "$srt"):force_style='${style}'" \
  -c:v libx264 -preset medium -crf 20 -c:a copy "$out"
echo "$out"
