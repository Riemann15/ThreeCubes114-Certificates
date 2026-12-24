#!/usr/bin/env python3
"""Exploratory exact arithmetic for additional tangent planes.
Requires SymPy. This is NOT an exclusion certificate for q=61 or q=97.
The prime set is intentionally finite; surviving divisors are necessary
candidates, not assertions of local solubility.
"""
import sympy as s
from math import gcd, isqrt
from functools import reduce
from itertools import product
a,b=s.symbols('a b')
def symbolic_identity():
 A,B,C=s.symbols('A B C')
 V=[B**2*a+C**2*b,-A**2*a,-A**2*b]
 F=sum(t**3 for t in V);Q=sum(i*t*t for i,t in zip((A,B,C),V))
 S=A**3+B**3+C**3
 result=s.resultant(F.subs(b,1),Q.subs(b,1),a)
 assert s.expand(result - A**12*(A**3+B**3)*(A**3+C**3)*(B**3+C**3)*S**2)==0
 disc=s.discriminant(F.subs(b,1),a)
 assert s.expand(disc +27*A**12*S*(A**3-B**3-C**3)*(A**3-B**3+C**3)*(A**3+B**3-C**3))==0
 print('SYMBOLIC_RESULTANT_AND_DISCRIMINANT_OK',flush=True)

def isprime_exact(p):
 return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def data(P,q):
 assert sum(x**3 for x in P)==114*q**3 and gcd(*P)==1
 n=[i*i for i in P]
 h,j,g=map(int,s.gcdex(n[0],n[1]))
 u=s.Matrix([n[1]//g,-n[0]//g,0]);v=s.Matrix([-h*n[2],-j*n[2],g])
 U=s.Matrix([list(u),list(v)]).lll();u=U.row(0).T;v=U.row(1).T
 assert q>2 and s.isprime(q)
 def ok(V):return all(int(c)%q==0 for c in V.cross(s.Matrix(P)))
 ts=[t for t in range(q) if ok(t*u+v)]
 if ts: W=s.Matrix([list(q*u),list(ts[0]*u+v)]).lll()
 else:
  assert ok(u)
  W=s.Matrix([list(u),list(q*v)]).lll()
 cross=W.row(0).cross(W.row(1))
 assert list(cross)==[q*i for i in n] or list(cross)==[-q*i for i in n]
 V=list(W.T*s.Matrix([a,b]))
 F=s.Poly(sum(t**3 for t in V),a,b);G=s.Poly(3*sum(i*t*t for i,t in zip(P,V)),a,b)
 c=reduce(gcd,map(int,F.coeffs()+G.coeffs()))
 assert c==3*q*q
 F=s.Poly(F.as_expr()/c,a,b);G=s.Poly(G.as_expr()/c,a,b)
 R=abs(int(s.resultant(F.as_expr().subs(b,1),G.as_expr().subs(b,1),a)))
 A,B,C=P
 assert R==abs(38**2*q*q*(A**3+B**3)*(A**3+C**3)*(B**3+C**3))
 fac=s.factorint(R)
 assert all(isprime_exact(int(p)) for p in fac)
 assert s.prod(p**e for p,e in fac.items())==R
 print('point',P,q,'basis',W.tolist(),'c',c,'F',F.as_expr(),'G',G.as_expr(),'R',s.factorint(R),flush=True)
 fs=list(map(int,F.coeffs()));gs=list(map(int,G.coeffs()));vv=[list(map(int,W.col(j))) for j in range(3)]
 assert len(fs)==4 and len(gs)==3
 def f(u,v):return ((fs[0]*u+fs[1]*v)*u+fs[2]*v*v)*u+fs[3]*v**3
 def g(u,v):return (gs[0]*u+gs[1]*v)*u+gs[2]*v*v
 def cls(z,p):return min(z%9,-z%9) if p==3 else pow(z%p,(p-1)//3,p) if p%3==1 else 1
 def table(p,e):
  # e=0: all directions mod p, e>0: only common roots; lift to one/two extra digits.
  if e==0:
   roots=[(t,1) for t in range(p)]+[(1,0)];power=p
  else:
   roots=[(t,1) for t in range(p) if f(t,1)%p==g(t,1)%p==0]
   if f(1,0)%p==g(1,0)%p==0:roots.append((1,0))
   power=p
   for j in range(1,e):
    roots=[(u+k*power,v) if v==1 else (u,v+k*power) for u,v in roots for k in range(p) if (f(u+k*power,v) if v==1 else f(u,v+k*power))%(power*p)==0 and (g(u+k*power,v) if v==1 else g(u,v+k*power))%(power*p)==0]
    power*=p
  # p=3: unit class uses mod9; e>0 needs at least one extra digit
  target=p**(e+(2 if p==3 else 1))
  # distinguish chart by v=1 (second chart v mod p=0)
  while power<target:
   roots=[(u+k*power,v) if v==1 else (u,v+k*power) for u,v in roots for k in range(p)]
   power*=p
  out=set()
  for u,v in roots:
   ff=f(u,v);gg=g(u,v)
   if ff%p**e or gg%p**e or ff%p**(e+1)==0:continue
   if p in (3,q):
    r=(-gg//p**e)*pow((ff//p**e)%p,-1,p)%p
    expected=(-q if p==3 else 0)
    if any((pi+r*(u*vi[0]+v*vi[1])-expected)%p for pi,vi in zip(P,vv)):continue
   out.add(cls(ff//p**e,p))
  return out
 ds=list(map(int,s.divisors(R)));print('initial',len(ds),flush=True)
 for p in sorted(set([2,3,7,13,19,31,37,43,61,67,73,79,97,103,q]+[int(t) for t in s.factorint(R) if t<1000]),key=lambda p:(p not in [2,3,q,7,19],p)):
  es={}
  def v(d):
   e=0
   while d%p==0:d//=p;e+=1
   return e,d
  for e in set(v(d)[0] for d in ds):es[e]=table(p,e)
  ds=[d for d in ds if cls(v(d)[1],p) in es[v(d)[0]]]
  print('p',p,'left',len(ds),'table',es,flush=True)
  if not ds:break
 print('remaining',ds,flush=True)
 assert len(ds)=={29:8,61:21,97:18}[q]
 if q==29: assert ds==[1349,1161323,5138999,82453933,192575161,364868929,13672836431,18416877859]
symbolic_identity()
for P,q in [((-77,-17,148),29),((77,101,290),61),((80,119,467),97)]:data(P,q)
