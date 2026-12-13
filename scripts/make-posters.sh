#!/usr/bin/env bash
# Regenerate poster stills for every video in videos/.
# Usage: scripts/make-posters.sh            (all videos, frame at 1s)
#        POSTER_AT=3 scripts/make-posters.sh (pick a different moment)
# Needs ffmpeg built with libwebp. Never touches the videos themselves.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p posters
at="${POSTER_AT:-1}"
for v in videos/*.mp4; do
  name="$(basename "$v" .mp4)"
  # Card poster: 540 px wide, shown at <= 270 CSS px (2x on retina).
  ffmpeg -v error -y -ss "$at" -i "$v" -frames:v 1 -vf "scale=540:-2" \
    -c:v libwebp -quality 74 "posters/$name.webp"
  # Large still for the featured slot: 720 px wide, shown at <= 380 CSS px.
  ffmpeg -v error -y -ss "$at" -i "$v" -frames:v 1 -vf "scale=720:-2" \
    -c:v libwebp -quality 72 "posters/$name-720.webp"
  echo "posters/$name.webp  posters/$name-720.webp"
done
