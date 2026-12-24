import ThreeCubes114.Sieve
import ThreeCubes114.Residues
import ThreeCubes114.CompactData

/-! Logical composition of the finite certificates. -/
namespace ThreeCubes114

open Sieve Residues

theorem candidate_rows_exact : rows.map Row.d = candidateValues := by decide

theorem every_candidate_has_obstruction (d : Nat) (hd : d ∈ candidateValues) :
    ∃ r : Row, r ∈ rows ∧ r.d = d ∧ ¬ HasCompatibleExponent r := by
  rw [← candidate_rows_exact] at hd
  obtain ⟨r, hr, hrd⟩ := List.mem_map.mp hd
  exact ⟨r, hr, hrd, no_compatible_of_mem r hr⟩

theorem every_survivor_has_obstruction (d : Nat) (hd : d ∈ stage29) :
    ∃ r : Row, r ∈ rows ∧ r.d = d ∧ ¬ HasCompatibleExponent r := by
  have hc : candidateValues.contains d = true :=
    List.all_eq_true.mp sieve_candidates d hd
  exact every_candidate_has_obstruction d (List.contains_iff_mem.mp hc)

#print axioms candidate_rows_exact
#print axioms every_survivor_has_obstruction

end ThreeCubes114
