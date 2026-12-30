#!/usr/bin/env bash
# Called by verify.sh with the current directory set to the fresh object tree.
set -euo pipefail
audit="$(cd "$(dirname "$0")" && pwd)"
test -f Audit.olean || { echo "Run bash verify.sh lean from the repository." >&2; exit 1; }
cp "$audit/Endpoints.lean" .
lean -j1 -M3400 -DwarningAsError=true -o Endpoints.olean Endpoints.lean | tee Endpoints.log
python3 - <<'PY'
from pathlib import Path
import re
expected = ['spring','square','intervalSquare','intervalShear','torusNumbers']
lines=Path('Endpoints.log').read_text().splitlines()
if len(lines)!=len(expected):
    raise SystemExit("Expected five endpoint reports")
for line, name in zip(lines, expected):
    m=re.fullmatch(r"'EndpointAudit\.(\w+)' depends on axioms: \[([^]]+)\]",line)
    if not m or m[1]!=name or set(m[2].split(', '))!={'propext','Classical.choice','Quot.sound'}:
        raise SystemExit("Unexpected endpoint report: "+line)
print("PASS: five endpoint checks")
PY

if [ "$(printenv CYCLIC_EXTERNAL || true)" != 1 ]; then exit 0; fi
for tool in leanexport con-ron nanoda_bin; do
  command -v "$tool" >/dev/null || { echo "Missing $tool" >&2; exit 1; }
done
cp "$audit/nanoda-config.json" .
python3 - <<'PY'
from pathlib import Path
import json
cfg=json.loads(Path("nanoda-config.json").read_text())
roots=[l.split()[-1] for l in Path("Audit.lean").read_text().splitlines() if l.startswith("#print axioms ")]
if len(set(roots))!=23 or cfg["pp_declars"]!=roots or cfg["unpermitted_axiom_hard_error"] is not True or \
        set(cfg["permitted_axioms"])!={"propext","Classical.choice","Quot.sound"}:
    raise SystemExit("Audit roots or configured axioms changed")
PY
# Names come from the checked list above. Do not export the five extra client declarations.
roots=$(awk '/^#print axioms / {print $3}' Audit.lean)
leanexport Audit -- $roots > proof.ndjson
python3 - <<'PY'
import hashlib,json
with open("proof.ndjson","rb") as f:
    first=json.loads(f.readline())
    if first["meta"]["lean"]["version"]!="4.35.0":
        raise SystemExit("Unexpected Lean version in export")
    f.seek(0)
    print("Export SHA-256",hashlib.file_digest(f,"sha256").hexdigest())
PY
con-ron --verified --jobs=1 proof.ndjson 2>&1 | tee con-ron.log
grep -Eq 'con-ron: accepted [1-9][0-9]* declarations \(--verified\)' con-ron.log
RAYON_NUM_THREADS=1 nanoda_bin nanoda-config.json < proof.ndjson > nanoda.log
python3 - <<'PY'
from pathlib import Path
import json,re
log=Path("nanoda.log").read_text()
r=re.search(r"^Checked [1-9]\d* declarations with no errors$",log,re.M)
if not r:
    raise SystemExit("Missing NanoDa success message")
for name in json.loads(Path("nanoda-config.json").read_text())["pp_declars"]:
    if not re.search(r"^theorem "+re.escape(name)+r"\s",log,re.M):
        raise SystemExit("Missing NanoDa statement: "+name)
print(r[0])
print("PASS: con-ron and NanoDa checked the export for the 23 release roots")
PY
