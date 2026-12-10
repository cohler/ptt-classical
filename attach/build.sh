#!/usr/bin/env bash
# Rebuild attach/prompt.txt, attach/bundle.txt and attach/fulltext.txt from the commits pinned in PROMPT.md.
# Run from the repository root. Needs git, curl and pdftotext.
set -euo pipefail

PROMPT=PROMPT.md
OUT=attach
[ -f "$PROMPT" ] || { echo "Run from the repository root (PROMPT.md not found)"; exit 1; }

# The prompt block: everything between the two ``` lines.
awk '/^```$/{f=!f; next} f' "$PROMPT" > "$OUT/prompt.txt"

# Every linked URL, in prompt order. The paper is handled separately.
URLS=$(grep -o 'https://raw\.githubusercontent\.com/[^ ]*' "$OUT/prompt.txt")
COUNT=$(printf '%s\n' "$URLS" | grep -c .)
[ "$COUNT" -eq 10 ] || { echo "Expected 10 GitHub links in the prompt, found $COUNT"; exit 1; }

: > "$OUT/bundle.txt"
for u in $URLS; do
  echo "===== FILE: $u =====" >> "$OUT/bundle.txt"
  # ptt-classical files come from the local repository; others (ptt-lean) are downloaded.
  if [[ "$u" == https://raw.githubusercontent.com/cohler/ptt-classical/* ]]; then
    rest=${u#https://raw.githubusercontent.com/cohler/ptt-classical/}
    git show "${rest%%/*}:${rest#*/}" >> "$OUT/bundle.txt"
  else
    curl -sfL "$u" >> "$OUT/bundle.txt"
  fi
  echo >> "$OUT/bundle.txt"
done

PAPER_URL=$(grep -o 'https://papers\.jcohler\.com/[^ ]*\.pdf' "$OUT/prompt.txt" | head -1)
pdftotext -layout "$OUT/physical-tether-theorem.pdf" /tmp/ptt-paper.txt
{
  echo "The full text of every linked source is included below this prompt, in place of the links: the paper (text extracted from the PDF) and the ten other linked files, each marked with its URL. Read them in place of the links."
  echo
  cat "$OUT/prompt.txt"
  echo
  echo
  echo "===== FILE: $PAPER_URL (text extracted from the PDF) ====="
  cat /tmp/ptt-paper.txt
  echo
  cat "$OUT/bundle.txt"
} > "$OUT/fulltext.txt"

echo "Rebuilt $OUT/prompt.txt, $OUT/bundle.txt, $OUT/fulltext.txt ($(grep -c '^===== FILE' "$OUT/bundle.txt") files in the bundle)."
