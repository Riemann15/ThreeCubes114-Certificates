#!/usr/bin/env python3
import re, json, math, warnings
from fractions import Fraction
from pathlib import Path
import sympy as s
from sympy.utilities.exceptions import SymPyDeprecationWarning
warnings.filterwarnings('ignore', category=SymPyDeprecationWarning)
ROOT=Path(__file__).resolve().parent
FIELDS={61:([-1260971046505512,-19955986332,-1,1],[Fraction(485832),Fraction(8),Fraction(0)]),97:([-1091895339252347700,-77728475713,0,1],[Fraction(-64296361104,367681),Fraction(115897,367681),Fraction(1,367681)])}
def parse(text):
    return [[Fraction(t.strip()) for t in row.split(',')] for row in re.findall(r'\[([^\[\]]+)\]',text)]
def load(q):
    unit=None;gens={}
    for l in (ROOT/f'gen{q}.log').read_text().splitlines():
        if l.startswith('UNIT_DATA '):unit=parse(l[10:])
        if l.startswith('FACTORS '):
            _,d,e,dat=l.split(' ',3);assert e=='1';gens[int(d)]=parse(dat)
    assert unit and len(gens)=={61:21,97:18}[q]
    return unit,gens
def red(c,p):
    return c.numerator*pow(c.denominator,-1,p)%p
def val(data,x,p):
    z=1
    for a,b,c,e in data:
        f=(red(a,p)+red(b,p)*x+red(c,p)*x*x)%p
        if not f:raise ValueError('zero factor')
        z=z*pow(f,int(e)%(p-1),p)%p
    return z
def roots(Q,p):
    x=s.Symbol('x')
    fac=s.factor_list(s.Poly(sum(c*x**i for i,c in enumerate(Q)),x,modulus=p))[1]
    return sorted([int(f.all_coeffs()[1])*(-pow(int(f.all_coeffs()[0]),-1,p))%p for f,e in fac if f.degree()==1 and e==1])
def evalth(th,r,p):return sum(red(c,p)*r**i for i,c in enumerate(th))%p
def order(v,p,fac):
    n=p-1
    for ell in fac:
        while n%ell==0 and pow(v,n//ell,p)==1:n//=ell
    return n
def check(q,limit=20000):
    Q,th=FIELDS[q];unit,gens=load(q);left=set(gens);out={}
    for p in s.primerange(5,limit):
        p=int(p);rr=roots(Q,p)
        if len(rr)!=3:continue
        try:
            uu=[val(unit,r,p) for r in rr];tt=[evalth(th,r,p) for r in rr]
        except ValueError:continue
        if len(set(tt))!=3:continue
        # Norm-one normalization; norm is exactly +/-1 from ideal verification.
        un=math.prod(uu)%p
        if un not in (1,p-1):raise AssertionError((q,p,un))
        uu=[u*un%p for u in uu]
        fac=s.factorint(p-1)
        # lcm of component orders = p-1 also certifies index coprime to p-1.
        if math.lcm(*(order(u,p,fac) for u in uu))!=p-1:continue
        coeff=[(tt[1]-tt[2])%p,(tt[2]-tt[0])%p,(tt[0]-tt[1])%p]
        hit=[]
        for d in sorted(left):
            try:aa=[val(gens[d],r,p) for r in rr]
            except ValueError:continue
            # Check span of 1 and theta over F_p for every possible unit exponent.
            y=aa[:];sol=[]
            for k in range(p-1):
                if sum(c*v for c,v in zip(coeff,y))%p==0:sol.append(k)
                y=[v*u%p for u,v in zip(uu,y)]
            if not sol:
                out[d]={'p':p,'roots':rr,'theta':tt,'u':uu,'raw_unit_norm':un,'alpha':aa,'factors_pminus1':list(map(int,fac))}
                hit.append(d)
        if hit:
            left-=set(hit);print(q,p,'excluded',hit,'remain',len(left),flush=True)
        if not left:break
    print(q,'remaining',sorted(left),flush=True)
    (ROOT/f'unitcert{q}.json').write_text(json.dumps(out,indent=2))
if __name__=='__main__':
    check(61);check(97)
