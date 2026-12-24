#!/usr/bin/env python3
"""Independent exact modular evaluation of frozen compact factors.
Uses Python standard library only, and does not compute class groups.
"""
from pathlib import Path
import ast,re,math
from fractions import Fraction
ROOT=Path(__file__).resolve().parent
def parse(text):
    return [[Fraction(t.strip()) for t in row.split(',')] for row in re.findall(r'\[([^\[\]]+)\]',text)]
def red(t,p):return t.numerator*pow(t.denominator,-1,p)%p
def val(data,r,p):
    z=1
    for a,b,c,e in data:
        t=(red(a,p)+red(b,p)*r+red(c,p)*r*r)%p
        assert t!=0 and e.denominator==1
        z=z*pow(t,int(e)%(p-1),p)%p
    return z
for q in (61,97):
    text=(ROOT/f'data{q}.gp').read_text()
    read=lambda k:re.search(r'^'+k+r'=(.*);$',text,re.M)[1]
    W=ast.literal_eval(read('W')); U=parse(read('Udata'))
    rows=re.split(r'\]\],\s*\[\[',read('Fdata')[1:-1])
    F=[parse(('' if i==0 else '[[')+r+('' if i==len(rows)-1 else ']]')) for i,r in enumerate(rows)]
    assert len(F)==len(W)=={61:21,97:18}[q]
    for row,alpha in zip(W,F):
        d,p,roots,theta,u,sign,a,fac=row
        assert [val(alpha,r,p) for r in roots]==a
        raw=[val(U,r,p) for r in roots]
        assert math.prod(raw)%p==sign and sign in (1,p-1)
        assert [z*sign%p for z in raw]==u
        coeff=[theta[1]-theta[2],theta[2]-theta[0],theta[0]-theta[1]]
        for k in range(p-1):
            z=[pow(v,k,p) for v in u]
            assert k==0 or z!=[1,1,1]
            assert sum(c*A*Z for c,A,Z in zip(coeff,a,z))%p!=0
        assert [pow(v,p-1,p) for v in u]==[1,1,1]
    print('COMPACT_AND_ORBIT_OK',q,len(W))
