#!/usr/bin/env python3
import re
import sys
from pathlib import Path
expected = re.findall(r"^#print axioms (\S+)", Path(__file__).with_name("Audit.lean").read_text(), re.M)
text=Path(sys.argv[1]).read_text()
actual={}
for line in text.splitlines():
    m=re.fullmatch(r"'([^']+)' (does not depend on any axioms|depends on axioms: \[(.*?)\])",line.strip())
    if not m: continue
    name=m.group(1)
    if name in actual: raise SystemExit(f"Duplicate audit: {name}")
    axioms=set(a.strip() for a in (m.group(3) or "").split(",") if a.strip())
    if axioms-{"propext","Classical.choice","Quot.sound"}:
        raise SystemExit(f"Unexpected axioms in {name}: {axioms}")
    actual[name]=axioms
if set(actual)!=set(expected): raise SystemExit("Incomplete axiom audit")
print(f"Axiom audit: {len(actual)} declarations; no extra axioms.")
