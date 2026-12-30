#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
out="$(mktemp -d "$PWD/.typeset.XXXXXXXX")"
trap 'rm -rf -- "$out"' EXIT
for pass in 1 2 3; do
  pdflatex -no-shell-escape -halt-on-error -interaction=nonstopmode -output-directory="$out" cyclic-strain.tex >"$out/terminal.log" || {
    cat "$out/terminal.log" >&2
    exit 1
  }
done
if grep -E 'Warning:|Overfull|Underfull' "$out/cyclic-strain.log"; then
  echo "Inspect typesetting diagnostics before distributing." >&2
  exit 1
fi
cp "$out/cyclic-strain.pdf" cyclic-strain.pdf
echo "Built paper/cyclic-strain.pdf"
