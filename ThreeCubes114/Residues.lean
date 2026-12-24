import Lean

/-! Kernel-checked finite Kummer residue contradictions.
The connection between an ideal's principality and the residue equalities
is established in the accompanying mathematical argument/PARI checker,
not assumed as an axiom here. -/
namespace ThreeCubes114.Residues

structure Row where
  d : Nat
  ell : Nat
  p : Nat
  q : Nat
  u : Nat
  v : Nat
  alpha : Nat
  beta : Nat
  deriving Repr, DecidableEq

def compatible (r : Row) : List Nat :=
  (List.range r.ell).filter fun k =>
    (r.u ^ k % r.p == r.alpha) && (r.v ^ k % r.q == r.beta)

def HasCompatibleExponent (r : Row) : Prop :=
  ∃ k : Nat, k < r.ell ∧ r.u ^ k % r.p = r.alpha ∧
    r.v ^ k % r.q = r.beta

theorem empty_implies_obstruction (r : Row) (h : compatible r = []) :
    ¬ HasCompatibleExponent r := by
  intro ⟨k, hk, h₁, h₂⟩
  have hm : k ∈ compatible r := by
    simp [compatible, hk, h₁, h₂]
  rw [h] at hm
  simp at hm

def r1349 : Row := ⟨1349, 7, 1009, 1051, 302, 801, 431, 491⟩
def r1161323 : Row := ⟨1161323, 7, 1009, 1051, 302, 801, 302, 217⟩
def r5138999 : Row := ⟨5138999, 7, 1009, 1051, 302, 801, 859, 396⟩
def r82453933 : Row := ⟨82453933, 7, 1009, 1051, 302, 801, 431, 396⟩
def r192575161 : Row := ⟨192575161, 7, 1009, 1051, 302, 801, 859, 1⟩
def r364868929 : Row := ⟨364868929, 7, 1009, 1051, 302, 801, 394, 1⟩
def r13672836431 : Row := ⟨13672836431, 3, 1009, 1021, 374, 368, 634, 368⟩
def r18416877859 : Row := ⟨18416877859, 7, 1009, 1051, 302, 801, 431, 402⟩

def rows : List Row :=
  [r1349, r1161323, r5138999, r82453933,
   r192575161, r364868929, r13672836431, r18416877859]

def firstExponents (r : Row) : List Nat :=
  (List.range r.ell).filter fun k => r.u ^ k % r.p == r.alpha

def secondExponents (r : Row) : List Nat :=
  (List.range r.ell).filter fun k => r.v ^ k % r.q == r.beta

theorem first_exponents :
    rows.map firstExponents = [[6], [1], [4], [6], [4], [2], [2], [6]] := by decide

theorem second_exponents :
    rows.map secondExponents = [[2], [3], [5], [5], [0], [0], [1], [4]] := by decide

theorem all_residues_are_roots :
    (rows.all fun r =>
      r.u ^ r.ell % r.p == 1 && r.v ^ r.ell % r.q == 1 &&
      r.alpha ^ r.ell % r.p == 1 && r.beta ^ r.ell % r.q == 1 &&
      r.u != 1 && r.v != 1) = true := by decide

theorem each_empty : rows.map compatible = [[], [], [], [], [], [], [], []] := by decide

theorem no1349 : ¬ HasCompatibleExponent r1349 := empty_implies_obstruction _ (by decide)
theorem no1161323 : ¬ HasCompatibleExponent r1161323 := empty_implies_obstruction _ (by decide)
theorem no5138999 : ¬ HasCompatibleExponent r5138999 := empty_implies_obstruction _ (by decide)
theorem no82453933 : ¬ HasCompatibleExponent r82453933 := empty_implies_obstruction _ (by decide)
theorem no192575161 : ¬ HasCompatibleExponent r192575161 := empty_implies_obstruction _ (by decide)
theorem no364868929 : ¬ HasCompatibleExponent r364868929 := empty_implies_obstruction _ (by decide)
theorem no13672836431 : ¬ HasCompatibleExponent r13672836431 := empty_implies_obstruction _ (by decide)
theorem no18416877859 : ¬ HasCompatibleExponent r18416877859 := empty_implies_obstruction _ (by decide)

theorem no_compatible_of_mem (r : Row) (h : r ∈ rows) :
    ¬ HasCompatibleExponent r := by
  simp only [rows, List.mem_cons, List.mem_nil_iff, or_false] at h
  rcases h with h | h | h | h | h | h | h | h
  · simpa [h] using no1349
  · simpa [h] using no1161323
  · simpa [h] using no5138999
  · simpa [h] using no82453933
  · simpa [h] using no192575161
  · simpa [h] using no364868929
  · simpa [h] using no13672836431
  · simpa [h] using no18416877859

/-- A logically explicit interface, not a claim that the bridge has been
formalized. The bridge is an input proposition, never an axiom. -/
theorem tangent_exclusion_of_bridge
    (bridge : ∀ x y z : Int, x^3 + y^3 + z^3 = 114 →
      5929*x + 289*y + 21904*z = 95874 →
      ∃ r, r ∈ rows ∧ HasCompatibleExponent r)
    (x y z : Int) (hc : x^3 + y^3 + z^3 = 114)
    (ht : 5929*x + 289*y + 21904*z = 95874) : False := by
  obtain ⟨r, hr, hk⟩ := bridge x y z hc ht
  exact no_compatible_of_mem r hr hk

#print axioms empty_implies_obstruction
#print axioms first_exponents
#print axioms second_exponents
#print axioms no_compatible_of_mem
#print axioms tangent_exclusion_of_bridge

end ThreeCubes114.Residues
