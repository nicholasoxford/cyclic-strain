#!/usr/bin/env bash
# Serial replay in a new directory. Read README.md for dependencies.
set -euo pipefail
ulimit -c 0
export PYTHONDONTWRITEBYTECODE=1 LEAN_NUM_THREADS=1
cd "$(dirname "$0")"
base="$PWD"
python_bin="$(command -v python3)"
mode="all"
if [ "$#" -gt 0 ]; then mode="$1"; fi
case "$mode" in
  all|lean|interval|finite) ;;
  *) echo "usage: bash verify.sh [all|lean|interval|finite]" >&2; exit 2;;
esac
"$python_bin" -B checks/emit.py
"$python_bin" -B checks/torus.py
if [ "$mode" = finite ]; then
  "$python_bin" -B checks/verify.py --finite-only
  exit 0
fi
if [ "$mode" = all ] || [ "$mode" = interval ]; then
  "$python_bin" -B -c 'import sys,flint; print("Python",sys.version.split()[0],"python-flint",flint.__version__,"FLINT",flint.__FLINT_VERSION__)'
  "$python_bin" -B checks/verify.py
fi
if [ "$mode" = all ] || [ "$mode" = lean ]; then
  cd lean
  packages="$PWD/.lake/packages"
  if [ -n "$(printenv MATHLIB_PACKAGES || true)" ]; then packages="$MATHLIB_PACKAGES"; fi
  if [ ! -d "$packages/mathlib/.lake/build/lib/lean" ]; then
    echo "Missing compiled Mathlib. Follow README.md, or set MATHLIB_PACKAGES." >&2
    exit 1
  fi
  packages="$(cd "$packages" && pwd)"
  rev="$(git -C "$packages/mathlib" rev-parse HEAD)"
  echo "Mathlib $rev"
  test "$rev" = 56a005855ea17e0b0958f73ec801ae140b0a1679
  build="$(mktemp -d "$base/.lean-replay.XXXXXXXX")"
  trap 'rm -rf -- "$build"' EXIT
  cp ./*.lean lean-toolchain "$build/"
  export LEAN_PATH="$build"
  for lib in "$packages"/*/.lake/build/lib/lean; do
    if [ -d "$lib" ]; then LEAN_PATH="$LEAN_PATH:$lib"; fi
  done
  cd "$build"
  lean --version
  lean --version | grep -F 'version 4.35.0,' >/dev/null
  for module in Cyclic Tables Assembly Deletion Interpolation Results Torus Audit; do
    echo "Checking $module.lean"
    lean -j1 -M3400 -o "$module.olean" "$module.lean" | tee "$module.log"
    if grep -Ei '(^|[[:space:]])(warning|error):|sorryAx|native_decide' "$module.log"; then exit 1; fi
  done
  "$python_bin" -B - <<'PY'
from pathlib import Path
import re
expected = [line.split()[-1] for line in Path("Audit.lean").read_text().splitlines()
            if line.startswith("#print axioms ")]
lines = Path("Audit.log").read_text().splitlines()
if len(expected) < 15 or len(lines) != len(expected):
    raise SystemExit("Missing or unexpected axiom reports")
for name, line in zip(expected, lines):
    if line == "'%s' does not depend on any axioms" % name:
        continue
    match = re.fullmatch(r"'([^']+)' depends on axioms: \[([^]]+)\]",line)
    if not match or match[1] != name or set(match[2].split(", ")) - {"propext","Classical.choice","Quot.sound"}:
        raise SystemExit("Unexpected axiom report: "+line)
print("PASS:",len(lines),"reports within the Lean standard axiom set")
PY
  bash "$base/audit/check.sh"
fi
echo "Replay passed ($mode)."
