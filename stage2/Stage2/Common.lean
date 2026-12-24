import Lean
namespace Stage2

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def mpowAux (p : Nat) : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, z => z
  | fuel+1, a, e, z =>
    if e == 0 then z else
      mpowAux p fuel (a*a % p) (e/2) (if e % 2 == 1 then z*a % p else z)

def mpow (p a e : Nat) : Nat := mpowAux p 16 (a%p) e 1

def modn (p : Nat) (x : Int) : Nat := (x % Int.ofNat p).toNat

def primeTrial (p : Nat) : Bool :=
  p >= 2 && (List.range p).all (fun d => d < 2 || p % d != 0)

def boundedTrial (p : Nat) : Bool :=
  p >= 2 && p < 500^2 && (List.range 500).all (fun d => d < 2 || d == p || p % d != 0)

structure Factor where
  a0 : Int
  a1 : Int
  a2 : Int
  den : Nat
  exp : Int
  deriving Repr

def compactEval (fs : List Factor) (p r : Nat) : Nat × Nat × Bool :=
  fs.foldl (fun (n,d,ok) t =>
    let e := modn (p-1) t.exp
    let v := modn p (t.a0+t.a1*Int.ofNat r+t.a2*Int.ofNat r^2)
    (n*mpow p v e % p,d*mpow p t.den e % p,ok && v != 0 && t.den%p != 0)) (1,1,true)

def resMatches (fs : List Factor) (p r w : Nat) : Bool :=
  let (n,d,ok) := compactEval fs p r
  ok && n == w*d%p

structure Witness where
  d : Nat
  p : Nat
  r1 : Nat
  r2 : Nat
  r3 : Nat
  t1 : Nat
  t2 : Nat
  t3 : Nat
  u1 : Nat
  u2 : Nat
  u3 : Nat
  sign : Nat
  a1 : Nat
  a2 : Nat
  a3 : Nat
  deriving Repr

def residueCheck (U A : List Factor) (w : Witness) : Bool :=
  let p := w.p
  (w.sign == 1 || w.sign == p-1) &&
  resMatches U p w.r1 (w.sign*w.u1%p) &&
  resMatches U p w.r2 (w.sign*w.u2%p) &&
  resMatches U p w.r3 (w.sign*w.u3%p) &&
  (w.u1*w.u2*w.u3)%p == 1 &&
  resMatches A p w.r1 w.a1 && resMatches A p w.r2 w.a2 && resMatches A p w.r3 w.a3

def orbitLoop (p c1 c2 c3 u1 u2 u3 : Nat) : Nat → Nat → Nat → Nat → Bool
  | 0, z1, z2, z3 => z1 == 1 && z2 == 1 && z3 == 1
  | n+1, z1, z2, z3 =>
    (z1 != 1 || z2 != 1 || z3 != 1) &&
    (c1*z1+c2*z2+c3*z3)%p != 0 &&
    orbitLoop p c1 c2 c3 u1 u2 u3 n (z1*u1%p) (z2*u2%p) (z3*u3%p)

def orbitCheck (w : Witness) : Bool :=
  let p := w.p
  let c1 := modn p (Int.ofNat w.t2 - Int.ofNat w.t3)*w.a1%p
  let c2 := modn p (Int.ofNat w.t3 - Int.ofNat w.t1)*w.a2%p
  let c3 := modn p (Int.ofNat w.t1 - Int.ofNat w.t2)*w.a3%p
  (c1+c2+c3)%p != 0 &&
  orbitLoop p c1 c2 c3 w.u1 w.u2 w.u3 (p-2) w.u1 w.u2 w.u3

def witnessField (Q : List Int) (th : List Int) (den : Nat) (w : Witness) : Bool :=
  let p := w.p
  let ev (r : Nat) := Q.foldl (fun z c => z*Int.ofNat r+c) 0
  let te (r : Nat) := th.foldl (fun z c => z*Int.ofNat r+c) 0
  primeTrial p && p < 65536 && den%p != 0 &&
  w.r1 < p && w.r2 < p && w.r3 < p &&
  w.r1 != w.r2 && w.r2 != w.r3 && w.r1 != w.r3 &&
  w.t1 != w.t2 && w.t2 != w.t3 && w.t1 != w.t3 &&
  [w.r1,w.r2,w.r3].all (fun r => modn p (ev r) == 0) &&
  modn p (te w.r1) == w.t1*den%p &&
  modn p (te w.r2) == w.t2*den%p &&
  modn p (te w.r3) == w.t3*den%p &&
  [w.u1,w.u2,w.u3,w.a1,w.a2,w.a3].all (fun t => t > 0 && t < p)

structure Cfg where
  q : Nat
  P : Int × Int × Int
  u : Int × Int × Int
  v : Int × Int × Int
  fc : Int × Int × Int × Int
  gc : Int × Int × Int
  fac : List (Nat × Nat)
  tab7 : Nat
  tab19 : Nat
  deriving Repr

def f (C : Cfg) (a b : Int) : Int :=
  let (e,f,g,h) := C.fc
  e*a^3+f*a^2*b+g*a*b^2+h*b^3

def g (C : Cfg) (a b : Int) : Int :=
  let (e,f,g) := C.gc
  e*a^2+f*a*b+g*b^2

def direction (C : Cfg) (a b : Int) : Int × Int × Int :=
  let (u1,u2,u3) := C.u
  let (v1,v2,v3) := C.v
  (u1*a+v1*b,u2*a+v2*b,u3*a+v3*b)

abbrev Chart := Bool × Nat
def coords (c : Chart) : Int × Int :=
  if c.1 then (1,Int.ofNat c.2) else (Int.ofNat c.2,1)
def charts (p pe : Nat) : List Chart :=
  ((List.range pe).map (fun t => (false,t))) ++ ((List.range (pe/p)).map (fun t => (true,p*t)))
def liftCharts (p pe : Nat) (cs : List Chart) : List Chart :=
  cs.flatMap (fun c => (List.range p).map (fun k => (c.1,c.2+k*pe)))
def common (C : Cfg) (pe : Nat) (c : Chart) : Bool :=
  let (a,b) := coords c
  modn pe (f C a b) == 0 && modn pe (g C a b) == 0
def roots (C : Cfg) (p : Nat) : Nat → List Chart
  | 0 => []
  | 1 => (charts p p).filter (common C p)
  | e+2 => (liftCharts p (p^(e+1)) (roots C p (e+1))).filter (common C (p^(e+2)))
def testCharts (C : Cfg) (p e : Nat) : List Chart :=
  if e==0 then charts p (if p==3 then 9 else p) else liftCharts p (p^e) (roots C p e)

def cubeClass (p : Nat) (d : Int) : Nat :=
  if p==3 then min (modn 9 d) (modn 9 (-d))
  else if p%3==1 then mpow p (modn p d) ((p-1)/3) else 1

def admissible (C : Cfg) (p e : Nat) (c : Chart) : Bool :=
  let (a,b) := coords c
  let pe := p^e
  let fi := f C a b / Int.ofNat pe
  let gi := g C a b / Int.ofNat pe
  common C pe c && modn p fi != 0 &&
    (if p != 3 && p != C.q then true else
      let (v1,v2,v3) := direction C a b
      let (p1,p2,p3) := C.P
      let target : Int := if p==3 then -Int.ofNat C.q else 0
      (List.range p).any (fun r =>
        let ri := Int.ofNat r
        modn p (ri*fi+gi)==0 && modn p (p1+ri*v1-target)==0 &&
        modn p (p2+ri*v2-target)==0 && modn p (p3+ri*v3-target)==0))

def allowed (C : Cfg) (p e : Nat) : List Nat :=
  if p==2 || p==3 then (if e==0 then [1] else [])
  else if p==7 then (if e==0 then [C.tab7] else [])
  else if p==19 then (if e==0 then [1,7,11] else if e==1 then [C.tab19] else [])
  else if p==C.q then (if e==0 then [1,mpow p 2 ((p-1)/3),mpow p 3 ((p-1)/3)] else [])
  else []

def covers (C : Cfg) (p e : Nat) (cs : List Nat) : Bool :=
  ((testCharts C p e).filter (admissible C p e)).all (fun t =>
    let (a,b) := coords t
    cs.contains (cubeClass p (f C a b / Int.ofNat (p^e))))

def divisors (C : Cfg) : List Nat :=
  C.fac.foldl (fun ds pe => ds.flatMap (fun d => (List.range (pe.2+1)).map (fun e => d*pe.1^e))) [1]

def after2 (C : Cfg) := (divisors C).filter (fun d => d%2!=0)
def after3 (C : Cfg) := (after2 C).filter (fun d => cubeClass 3 (Int.ofNat d)==1)
def after7 (C : Cfg) := (after3 C).filter (fun d => cubeClass 7 (Int.ofNat d)==C.tab7)
def after19 (C : Cfg) := (after7 C).filter (fun d =>
  if d%(19^2)==0 then false else if d%19==0 then cubeClass 19 (Int.ofNat (d/19))==C.tab19
  else ([1,7,11] : List Nat).contains (cubeClass 19 (Int.ofNat d)))
def last (C : Cfg) := (after19 C).filter (fun d => d % C.q != 0)

def det : Nat → List (List Int) → Int
  | 0,_ => 1
  | _+1,[] => 0
  | n+1,row::rest =>
    ((List.range row.length).map (fun j =>
       (if j%2==0 then (1:Int) else -1)*row[j]!*
       det n (rest.map (fun r => r.take j ++ r.drop (j+1))))).foldl (·+·) 0

def sylvester (C : Cfg) : List (List Int) :=
  let (a,b,c,d) := C.fc
  let (e,f,g) := C.gc
  [[a,b,c,d,0],[0,a,b,c,d],[e,f,g,0,0],[0,e,f,g,0],[0,0,e,f,g]]

def resultant (C : Cfg) : Nat := det 5 (sylvester C) |>.natAbs


def reducedFac (C : Cfg) : List (Nat × Nat) :=
  (C.fac.filter (fun pe => pe.1 != 2 && pe.1 != C.q)).map (fun pe =>
    if pe.1==19 then (19,1) else pe)

def reducedDivisors (C : Cfg) : List Nat :=
  (reducedFac C).foldl (fun ds pe =>
    ds.flatMap (fun d => (List.range (pe.2+1)).map (fun e => d*pe.1^e))) [1]

def reducedLast (C : Cfg) : List Nat :=
  (reducedDivisors C).filter (fun d =>
    cubeClass 3 (Int.ofNat d)==1 && cubeClass 7 (Int.ofNat d)==C.tab7 &&
    (if d%19==0 then cubeClass 19 (Int.ofNat (d/19))==C.tab19
     else ([1,7,11] : List Nat).contains (cubeClass 19 (Int.ofNat d))))

def geometryCheck (C : Cfg) : Bool :=
  let (p1,p2,p3) := C.P
  let (u1,u2,u3) := C.u
  let (v1,v2,v3) := C.v
  let (a,b,c,d) := C.fc
  let (e,f,g) := C.gc
  let q := Int.ofNat C.q
  let n1 := p1^2
  let n2 := p2^2
  let n3 := p3^2
  let w1 := u2*v3-u3*v2
  let w2 := u3*v1-u1*v3
  let w3 := u1*v2-u2*v1
  p1^3+p2^3+p3^3 == 114*q^3 &&
  Nat.gcd (Nat.gcd n1.natAbs n2.natAbs) n3.natAbs==1 &&
  n1*u1+n2*u2+n3*u3==0 && n1*v1+n2*v2+n3*v3==0 &&
  ((w1==q*n1 && w2==q*n2 && w3==q*n3) || (w1== -q*n1 && w2== -q*n2 && w3== -q*n3)) &&
  modn C.q (u1*p2-u2*p1)==0 && modn C.q (u1*p3-u3*p1)==0 &&
  modn C.q (u2*p3-u3*p2)==0 && modn C.q (v1*p2-v2*p1)==0 &&
  modn C.q (v1*p3-v3*p1)==0 && modn C.q (v2*p3-v3*p2)==0 &&
  u1^3+u2^3+u3^3==3*q^2*a &&
  3*(u1^2*v1+u2^2*v2+u3^2*v3)==3*q^2*b &&
  3*(u1*v1^2+u2*v2^2+u3*v3^2)==3*q^2*c &&
  v1^3+v2^3+v3^3==3*q^2*d &&
  p1*u1^2+p2*u2^2+p3*u3^2==q^2*e &&
  2*(p1*u1*v1+p2*u2*v2+p3*u3*v3)==q^2*f &&
  p1*v1^2+p2*v2^2+p3*v3^2==q^2*g

end Stage2
