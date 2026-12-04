#!/usr/bin/env bash
# concat.sh out.mp4 clip1.mp4 clip2.mp4 ...  (clips must be normalized by normalize.sh)
set -euo pipefail
out="$1"; shift
list=$(mktemp -t ckconcat).txt
for f in "$@"; do printf "file '%s'\n" "$(cd "$(dirname "$f")" && pwd)/$(basename "$f")" >> "$list"; done
ffmpeg -hide_banner -loglevel error -y -f concat -safe 0 -i "$list" -c copy "$out"
rm -f "$list"; echo "$out"
