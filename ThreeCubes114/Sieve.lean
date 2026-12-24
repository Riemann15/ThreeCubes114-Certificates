import Lean

/-! Kernel-checked finite local tables and divisor sieve.
We use projective charts (t,1) and (1,t), with t divisible by p in the
second chart. For positive valuations we lift only common roots.
The accompanying proof explains why these are necessary conditions. -/
namespace ThreeCubes114.Sieve

set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

def f (a b : Int) : Int :=
  -143425*a^3 - 586122*a^2*b - 456452*a*b^2 - 238800*b^3

def g2 (a b : Int) : Int :=
  -46506*a^2 - 86556*a*b - 54046*b^2

abbrev Chart := Bool × Nat

def coords (c : Chart) : Int × Int :=
  if c.1 then (1, Int.ofNat c.2) else (Int.ofNat c.2, 1)

def charts (p q : Nat) : List Chart :=
  ((List.range q).map (fun t => (false,t))) ++
  ((List.range (q/p)).map (fun t => (true,p*t)))

def liftCharts (p pe : Nat) (cs : List Chart) : List Chart :=
  cs.flatMap fun c => (List.range p).map fun k => (c.1,c.2+k*pe)

def commonRoot (pe : Nat) (c : Chart) : Bool :=
  let (a,b) := coords c
  f a b % Int.ofNat pe == 0 && g2 a b % Int.ofNat pe == 0

def roots1 (p : Nat) : List Chart := (charts p p).filter (commonRoot p)
def roots2 (p : Nat) : List Chart :=
  (liftCharts p p (roots1 p)).filter (commonRoot (p^2))
def roots3 (p : Nat) : List Chart :=
  (liftCharts p (p^2) (roots2 p)).filter (commonRoot (p^3))

def testCharts (p e : Nat) : List Chart :=
  if e == 0 then charts p (if p == 3 then 9 else p)
  else if e == 1 then liftCharts p p (roots1 p)
  else if e == 2 then liftCharts p (p^2) (roots2 p)
  else liftCharts p (p^3) (roots3 p)

def cubeClass (p : Nat) (d : Int) : Nat :=
  if p == 3 then min (d % 9).toNat ((-d) % 9).toNat
  else if p % 3 == 1 then ((d % Int.ofNat p).toNat ^ ((p-1)/3)) % p
  else 1

def direction (a b : Int) : Int × Int × Int :=
  (-745*a - 797*b, 353*a - 475*b, 197*a + 222*b)

def specialCongruence (p : Nat) (a b fi gi : Int) : Bool :=
  if p != 3 && p != 29 then true
  else
    let (v₁,v₂,v₃) := direction a b
    let pp := Int.ofNat p
    let target := if p == 3 then (58 : Int) else 0
    (List.range p).any fun rn =>
      let r := Int.ofNat rn
      (r*fi + gi) % pp == 0 &&
      (-77 + r*v₁ - target) % pp == 0 &&
      (-17 + r*v₂ - target) % pp == 0 &&
      (148 + r*v₃ - target) % pp == 0

def admissibleChart (p e : Nat) (c : Chart) : Bool :=
  let (a,b) := coords c
  let pe := Int.ofNat (p^e)
  let fi := f a b / pe
  let gi := g2 a b / pe
  f a b % pe == 0 && g2 a b % pe == 0 &&
    fi % Int.ofNat p != 0 && specialCongruence p a b fi gi

def localClasses (p e : Nat) : List Nat :=
  ((testCharts p e).filter (admissibleChart p e)).map fun c =>
    let (a,b) := coords c
    cubeClass p (f a b / Int.ofNat (p^e))

def table (p e : Nat) : List Nat :=
  if p == 2 then (if e == 0 then [1] else [])
  else if p == 3 then (if e == 0 then [1] else [])
  else if p == 7 then (if e == 0 then [4] else [])
  else if p == 19 then (if e == 0 then [1,7,11] else if e == 1 then [7] else [])
  else if p == 29 then (if e == 0 then [1] else [])
  else []

def tableCovers (p e : Nat) : Bool :=
  (localClasses p e).all fun c => (table p e).contains c

theorem local_2_0 : tableCovers 2 0 = true := by decide
theorem local_2_1 : tableCovers 2 1 = true := by decide
theorem local_2_2 : tableCovers 2 2 = true := by decide
theorem local_2_3 : tableCovers 2 3 = true := by decide
theorem local_3_0 : tableCovers 3 0 = true := by decide
theorem local_7_0 : tableCovers 7 0 = true := by decide
theorem local_19_0 : tableCovers 19 0 = true := by decide
theorem local_19_1 : tableCovers 19 1 = true := by decide
theorem local_19_2 : tableCovers 19 2 = true := by decide
theorem local_29_0 : tableCovers 29 0 = true := by decide
theorem local_29_1 : tableCovers 29 1 = true := by decide
theorem local_29_2 : tableCovers 29 2 = true := by decide

def R : Nat := 5052148715648964634213624
/-- Small exact determinant by Laplace expansion. The constant matrix below
is the Sylvester matrix of f(t,1) and g2(t,1). -/
def determinant : Nat → List (List Int) → Int
  | 0, _ => 1
  | _+1, [] => 0
  | n+1, row :: rest =>
    ((List.range row.length).map fun j =>
      (if j % 2 == 0 then (1 : Int) else -1) * row[j]! *
      determinant n (rest.map fun r => r.take j ++ r.drop (j+1))).foldl (·+·) 0

def sylvester : List (List Int) :=
  [[-143425,-586122,-456452,-238800,0],
   [0,-143425,-586122,-456452,-238800],
   [-46506,-86556,-54046,0,0],
   [0,-46506,-86556,-54046,0],
   [0,0,-46506,-86556,-54046]]

theorem resultant_determinant : (determinant 5 sylvester).natAbs = R := by decide

def factors : List (Nat × Nat) :=
  [(2,3),(19,2),(29,2),(47,1),(71,1),(131,1),(4909,1),(39229,1),(24709,1)]

theorem resultant_factorization :
    (factors.map (fun pe => pe.1^pe.2)).foldl (·*·) 1 = R := by decide

/-- Trial division checks (all factors are less than 201^2). -/
def trial200 (p : Nat) : Bool :=
  (List.range 201).all fun d => d < 2 || d == p || p % d != 0

theorem factor_trial_checks :
    (factors.all fun pe => pe.1 >= 2 && pe.1 <= 40000 && trial200 pe.1) = true := by decide

/-- For a common slope t modulo p, the quotient of the cubic by X-t
is quadratic and the quotient of g2 is linear. The expression below is
the resultant of those two quotients. A nonzero value rules out a second
common slope. At 19 the common root is repeated; enumerate all residues. -/
def slopeCheck (p t r : Nat) : Bool :=
  let pp := Int.ofNat p
  let tt := Int.ofNat t
  let b := -586122 - 143425*tt
  let c := -456452 - 586122*tt - 143425*tt^2
  let e := -86556 - 46506*tt
  f tt 1 % pp == 0 && g2 tt 1 % pp == 0 &&
    (if p == 19 then
      (List.range p).filter (fun r => f (Int.ofNat r) 1 % pp == 0 && g2 (Int.ofNat r) 1 % pp == 0) == [t]
    else (-143425*e^2 - b*e*(-46506) + c*(-46506)^2) % pp != 0) &&
    (143425*t) % p == r

theorem common_slope_checks :
    slopeCheck 19 12 4 = true ∧ slopeCheck 47 38 30 = true ∧
    slopeCheck 71 11 55 = true ∧ slopeCheck 131 45 17 = true ∧
    slopeCheck 4909 1494 4009 = true ∧ slopeCheck 39229 37230 18186 = true ∧
    slopeCheck 24709 14360 13723 = true := by decide

def enumerateDivisors : List Nat :=
  factors.foldl (fun ds pe =>
    ds.flatMap fun d => (List.range (pe.2+1)).map fun e => d * pe.1^e) [1]

def stage2 : List Nat := enumerateDivisors.filter fun d => d % 2 != 0
def stage3 : List Nat := stage2.filter fun d => cubeClass 3 (Int.ofNat d) == 1
def stage7 : List Nat := stage3.filter fun d => cubeClass 7 (Int.ofNat d) == 4
def stage19 : List Nat := stage7.filter fun d =>
  if d % (19^2) == 0 then false
  else if d % 19 == 0 then cubeClass 19 (Int.ofNat (d/19)) == 7
  else ([1,7,11] : List Nat).contains (cubeClass 19 (Int.ofNat d))
def stage29 : List Nat := stage19.filter fun d => d % 29 != 0

def candidateValues : List Nat :=
  [1349,1161323,5138999,82453933,192575161,364868929,13672836431,18416877859]

theorem sieve_counts :
    [enumerateDivisors.length, stage2.length, stage3.length, stage7.length,
      stage19.length, stage29.length] = [2304,576,192,64,30,8] := by decide

theorem sieve_candidates :
    (stage29.all fun d => candidateValues.contains d) = true := by decide

theorem all_candidates_survive :
    (candidateValues.all fun d => stage29.contains d) = true := by decide

#print axioms resultant_determinant
#print axioms local_29_2
#print axioms common_slope_checks
#print axioms sieve_counts
#print axioms sieve_candidates
#print axioms all_candidates_survive

end ThreeCubes114.Sieve
