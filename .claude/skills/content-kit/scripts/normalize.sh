#!/usr/bin/env bash
# normalize.sh in out.mp4 [bg_hex]  -> 1080x1920, 30 fps, H.264 + AAC 48k. Keeps aspect, pads the rest.
set -euo pipefail
in="$1"; out="$2"; bg="${3:-0x111111}"
has_audio=$(ffprobe -v error -select_streams a -show_entries stream=index -of csv=p=0 "$in" | head -1)
vf="scale=1080:1920:force_original_aspect_ratio=decrease,pad=1080:1920:(ow-iw)/2:(oh-ih)/2:color=${bg},fps=30,format=yuv420p,setsar=1"
if [ -n "$has_audio" ]; then
  ffmpeg -hide_banner -loglevel error -y -i "$in" -vf "$vf" -c:v libx264 -preset medium -crf 20 -c:a aac -ar 48000 -ac 2 -b:a 160k "$out"
else
  # add silent audio so concat works
  ffmpeg -hide_banner -loglevel error -y -i "$in" -f lavfi -i anullsrc=r=48000:cl=stereo -vf "$vf" -shortest -c:v libx264 -preset medium -crf 20 -c:a aac -ar 48000 -ac 2 -b:a 160k "$out"
fi
echo "$out"
