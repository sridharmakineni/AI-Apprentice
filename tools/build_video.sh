#!/usr/bin/env bash
# Assemble video 1 from the rendered slides.
#
#   ./tools/build_video.sh                 silent, timings only
#   ./tools/build_video.sh narration.wav   with a voice track mixed in
#
# The slides come from tools/carousel.typ via:
#   typst compile --format png --ppi 254 tools/carousel.typ "build/frames/slide-{0p}.png"
#
# Durations are the ones derived from the script's word counts in promo/video.md.
# Change them here and re-run; nothing else needs touching.
#
# Why this rather than a video editor: the frames are already exactly 1920x1080
# and the timings are already computed, so there is nothing for an editor to
# decide. Doing it here also means the video rebuilds from source like everything
# else in this repo, instead of living in somebody's unsaved project file.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FRAMES="$ROOT/build/frames"
OUT="$ROOT/build/video-1-seven-stages.mp4"
AUDIO="${1:-}"

# Seconds per slide, in order. See the timing table in promo/video.md.
DURATIONS=(8 21 13 22 11 24 22 15 14 17)

# ---- find ffmpeg ----------------------------------------------------------
LOCAL_WIN="${LOCALAPPDATA:-}"
if [ -n "$LOCAL_WIN" ]; then
  LOCAL_POSIX="/$(echo "$LOCAL_WIN" | sed 's|\\|/|g; s|^\([A-Za-z]\):|\1|')"
else
  LOCAL_POSIX="$HOME/AppData/Local"
fi

if command -v ffmpeg >/dev/null 2>&1; then
  FFMPEG=$(command -v ffmpeg)
else
  FFMPEG=$(find "$LOCAL_POSIX/Microsoft/WinGet/Packages" -iname "ffmpeg.exe" 2>/dev/null | head -1 || true)
fi
[ -n "${FFMPEG:-}" ] && [ -e "$FFMPEG" ] || {
  echo "ffmpeg not found -- winget install Gyan.FFmpeg"; exit 1; }

# ---- check the frames are all there ---------------------------------------
for i in $(seq -w 1 10); do
  [ -f "$FRAMES/slide-$i.png" ] || {
    echo "Missing $FRAMES/slide-$i.png -- re-render the frames first"; exit 1; }
done

# ---- concat list ----------------------------------------------------------
# The demuxer ignores the final entry's duration, so the last file is repeated
# with no duration to make the real last slide hold for its full time.
LIST="$ROOT/build/_frames.txt"
: > "$LIST"
total=0
for idx in "${!DURATIONS[@]}"; do
  n=$(printf "%02d" $((idx + 1)))
  echo "file '$FRAMES/slide-$n.png'" >> "$LIST"
  echo "duration ${DURATIONS[$idx]}" >> "$LIST"
  total=$((total + DURATIONS[idx]))
done
echo "file '$FRAMES/slide-10.png'" >> "$LIST"

echo "  $total seconds across ${#DURATIONS[@]} slides"

# ---- encode ---------------------------------------------------------------
# yuv420p because without it the file will not play on most phones.
# -r 30 gives a constant frame rate, which YouTube prefers to the variable one
# the concat demuxer produces on its own.
if [ -n "$AUDIO" ]; then
  [ -f "$AUDIO" ] || { echo "No audio file at $AUDIO"; exit 1; }
  echo "  mixing in $(basename "$AUDIO")"
  "$FFMPEG" -y -loglevel error -stats \
    -f concat -safe 0 -i "$LIST" \
    -i "$AUDIO" \
    -c:v libx264 -preset slow -crf 18 -pix_fmt yuv420p -r 30 \
    -c:a aac -b:a 192k -shortest \
    "$OUT"
else
  echo "  no audio track -- silent video"
  "$FFMPEG" -y -loglevel error -stats \
    -f concat -safe 0 -i "$LIST" \
    -c:v libx264 -preset slow -crf 18 -pix_fmt yuv420p -r 30 \
    "$OUT"
fi

rm -f "$LIST"

echo
ls -lh "$OUT" | awk '{printf "  %s  %s\n", $9, $5}'
