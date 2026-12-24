#!/usr/bin/env python3
"""Fail-closed exact replay check plus frozen Lean/GP witness linkage."""
from pathlib import Path
import ast, re, sys
R=Path(__file__).resolve().parent
expected=[]
for q in (61,97):
    src=(R/f'data{q}.gp').read_text()
    read=lambda k:ast.literal_eval(re.search(r'^'+k+r'=(.*);$',src,re.M)[1])
    D,W=read('D'),read('W')
    assert len(D)=={61:21,97:18}[q]
    assert [w[0] for w in W]==D
    expected.append(f'UNIT_OK {q}')
    for row in W:
        d,p,rr,tt,uu,sign,aa,fac=row
        expected += [f'IDEAL_OK {q} {d}',f'ORBIT_OK {q} {d} {p}']
    expected.append(f'STAGE2_ALL_OK {q}')
    lean=(R/'Stage2'/f'Orbit{q}.lean').read_text()
    leanD=ast.literal_eval(re.search(r'^def candidates : List Nat := (.*)$',lean,re.M)[1])
    assert leanD==D
    for i,row in enumerate(W):
        d,p,rr,tt,uu,sign,aa,fac=row
        vals=[d,p,*rr,*tt,*uu,sign,*aa]
        assert f'def witness_{i} : Witness := ⟨'+','.join(map(str,vals))+'⟩' in lean
    sieve=(R/'Stage2'/f'Sieve{q}.lean').read_text()
    assert ast.literal_eval(re.search(r'^def candidates : List Nat := (.*)$',sieve,re.M)[1])==D
    pilot=(R/'pilot'/'evidence.txt').read_text()
    line=next(l for l in pilot.splitlines() if f') {q} basis' in l)
    assert ast.literal_eval(pilot.split(line)[1].split('remaining ')[1].splitlines()[0])==D
log=Path(sys.argv[1] if len(sys.argv)>1 else R/'verify.log').read_text().splitlines()
assert [l.strip() for l in log if l.strip()]==expected, 'unexpected, incomplete or erroneous transcript'
print('STAGE2_TRANSCRIPT_AND_WITNESS_LINKAGE_OK: 39 ideal identities, 39 orbit exclusions')
