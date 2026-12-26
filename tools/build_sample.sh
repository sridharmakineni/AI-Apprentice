#!/usr/bin/env bash
# Build the free sample from the real book.
#
#   ./tools/build_sample.sh
#
# Pages are extracted from the built PDF rather than typeset separately, so the
# sample IS the book -- same typesetting, same diagrams, no second source to
# drift. Run tools/build_book.sh first.
#
# Pages 1-10: title, contents, the front matter that says who the book is for,
# chapter 1's opener, the nesting diagram, and the automation-versus-machine-
# learning distinction. It stops mid-chapter on purpose, before the payoff.
#
# Ten of forty-seven is generous -- Amazon gives about ten percent -- but three
# of those pages are front matter that is marketing anyway, and the argument for
# a sample is that someone can judge the writing rather than the description of
# it. A sample too short to judge is worth nothing.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BOOK="$ROOT/build/AI-Apprentice-Foundations.pdf"
OUT="$ROOT/site/AI-Apprentice-Foundations-sample.pdf"
WORK="$ROOT/build/_sample"
LAST_PAGE=10

LOCAL_WIN="${LOCALAPPDATA:-}"
if [ -n "$LOCAL_WIN" ]; then
  LOCAL_POSIX="/$(echo "$LOCAL_WIN" | sed 's|\\|/|g; s|^\([A-Za-z]\):|\1|')"
else
  LOCAL_POSIX="$HOME/AppData/Local"
fi
POPPLER="$LOCAL_POSIX/Microsoft/WinGet/Packages/oschwartz10612.Poppler_Microsoft.Winget.Source_8wekyb3d8bbwe/poppler-26.09.0/Library/bin"
TYPST_DIR="$LOCAL_POSIX/Microsoft/WinGet/Packages/Typst.Typst_Microsoft.Winget.Source_8wekyb3d8bbwe/typst-x86_64-pc-windows-msvc"

PDFSEP=$(command -v pdfseparate || echo "$POPPLER/pdfseparate.exe")
PDFUNITE=$(command -v pdfunite || echo "$POPPLER/pdfunite.exe")
PDFINFO=$(command -v pdfinfo || echo "$POPPLER/pdfinfo.exe")
PDFCAIRO=$(command -v pdftocairo || echo "$POPPLER/pdftocairo.exe")
TYPST=$(command -v typst || echo "$TYPST_DIR/typst.exe")

for bin in "$PDFSEP" "$PDFUNITE" "$TYPST"; do
  [ -e "$bin" ] || { echo "Missing $bin"; exit 1; }
done
[ -f "$BOOK" ] || { echo "No book at $BOOK -- run tools/build_book.sh"; exit 1; }

rm -rf "$WORK"; mkdir -p "$WORK"

echo "  extracting pages 1-$LAST_PAGE"
"$PDFSEP" -f 1 -l "$LAST_PAGE" "$BOOK" "$WORK/p-%02d.pdf"

echo "  rendering the closing page"
"$TYPST" compile "$ROOT/tools/sample_end.typ" "$WORK/p-99.pdf"

echo "  joining"
# An array, not $(ls ...): the repo path contains a space and word splitting
# silently truncates it to the first segment.
mapfile -t PAGES < <(find "$WORK" -name "p-*.pdf" | sort)
"$PDFUNITE" "${PAGES[@]}" "$WORK/joined.pdf"

# pdfunite does not deduplicate font objects, so each separated page carries the
# full font set and the result came out at 5.1 MB -- seven times the whole book.
# Re-writing through pdftocairo merges them and lands at about 300 KB. Text stays
# selectable; it is not rasterising.
echo "  rewriting to drop duplicated fonts"
"$PDFCAIRO" -pdf "$WORK/joined.pdf" "$OUT"

rm -rf "$WORK"

echo
"$PDFINFO" "$OUT" | grep -iE "^pages|^page size" | sed 's/^/  /'
ls -lh "$OUT" | awk '{printf "  %-52s %s\n", $9, $5}'
