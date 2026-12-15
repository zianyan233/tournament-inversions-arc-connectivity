#!/usr/bin/env bash
# Run within the project that contains the pinned toolchain and manifest.
set -euo pipefail
cd "$(dirname "$0")"
log=$(mktemp)
trap 'rm -f "$log"' EXIT
./locked.sh lake build 2>&1 | tee "$log"
python3 - "$log" <<'PY'
from pathlib import Path
import re
import sys

text = Path(sys.argv[1]).read_text()
if re.search(r'\b(sorry|admit|axiom|native_decide)\b', Path('TripleInversions.lean').read_text()):
    raise SystemExit("unexpected proof placeholder or trust extension")
expected = {"invariant", "no_tight", "impossible", "question17"}
reports = re.findall(r"'TripleInversions\.(\w+)' depends on axioms: \[([^\]]*)\]", text)
if {name for name, _ in reports} != expected:
    raise SystemExit("missing or unexpected #print axioms report")
for name, body in reports:
    deps = {item.strip() for item in body.split(",")}
    if not deps <= {"propext", "Classical.choice", "Quot.sound"}:
        raise SystemExit(f"unexpected dependencies of {name}: {deps}")
print(f"PASS ({len(expected)} axiom reports)")
PY
cp "$log" build.log
