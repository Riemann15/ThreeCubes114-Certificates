import Lean

/-! Pure modular evaluation of compact factors (independent of PARI).
Each factor is (a0+a1*x+a2*x^2)/den raised to exp.
Exponents are reduced modulo ell. We accumulate numerator and denominator
separately, and cross multiply the final power symbols; no inverses or
expanded algebraic units are needed. -/
namespace ThreeCubes114.Compact

structure Factor where
  a0 : Int
  a1 : Int
  a2 : Int
  den : Nat
  exp : Int
  deriving Repr

def factorNumerator (t : Factor) (p r : Nat) : Nat :=
  ((t.a0 + t.a1*Int.ofNat r + t.a2*(Int.ofNat r)^2) % Int.ofNat p).toNat

def accumulate (fs : List Factor) (ell p r : Nat) : Nat × Nat :=
  fs.foldl (fun nd t =>
    let e := (t.exp % Int.ofNat ell).toNat
    ((nd.1 * (factorNumerator t p r)^e) % p,
     (nd.2 * (t.den % p)^e) % p)) (1,1)

def residueMatches (fs : List Factor) (ell p r wanted : Nat) : Bool :=
  let nd := accumulate fs ell p r
  let e := (p-1)/ell
  nd.1 != 0 && nd.2 != 0 &&
  nd.1^e % p == (wanted * nd.2^e) % p

def fieldPoly (r : Nat) : Nat :=
  r^3 + r^2 + 4407278594*r + 94884494877500

def primeByTrial (p : Nat) : Bool :=
  p >= 2 && (List.range p).all fun d => d < 2 || p % d != 0

set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

theorem irreducible_cubic_mod41_no_root :
    (List.range 41).filter (fun r => fieldPoly r % 41 == 0) = [] := by decide

theorem witness_primes_trial :
    [1009,1021,1051].all primeByTrial = true := by decide

theorem witness_roots :
    fieldPoly 354 % 1009 = 0 ∧ fieldPoly 832 % 1021 = 0 ∧
    fieldPoly 210 % 1051 = 0 := by decide

theorem unique_root_1009 :
    (List.range 1009).filter (fun r => fieldPoly r % 1009 == 0) = [354] := by decide
theorem unique_root_1021 :
    (List.range 1021).filter (fun r => fieldPoly r % 1021 == 0) = [832] := by decide
theorem unique_root_1051 :
    (List.range 1051).filter (fun r => fieldPoly r % 1051 == 0) = [210] := by decide

end ThreeCubes114.Compact
