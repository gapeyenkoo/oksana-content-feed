#!/bin/bash
# Rebuild approved.tsv from all archive/wNN.tsv files.
# Header comes from the first archive file; subsequent files contribute data rows only.
# Order: archive files sorted alphabetically (w19, w20, w21, ...).
set -e

cd "$(dirname "$0")/.."
OUT=approved.tsv
ARCHIVES=$(ls archive/w*.tsv | sort)

if [ -z "$ARCHIVES" ]; then
  echo "No archive files in archive/" >&2
  exit 1
fi

# Header from first file
FIRST=$(echo "$ARCHIVES" | head -1)
head -1 "$FIRST" > "$OUT"

# Data rows from all files (skip header line of each)
for f in $ARCHIVES; do
  tail -n +2 "$f" >> "$OUT"
done

echo "Wrote $OUT: $(wc -l < $OUT) lines from $(echo "$ARCHIVES" | wc -l) archive files"
