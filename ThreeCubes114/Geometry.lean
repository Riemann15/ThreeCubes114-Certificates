import Lean

/-! Exact integer identities for the tangent-plane reduction. No external axioms. -/
namespace ThreeCubes114.Geometry

theorem rational_point_numerator :
    (-77 : Int)^3 + (-17 : Int)^3 + 148^3 = 114 * 29^3 := by decide

theorem tangent_constant : (114 : Int) * 29^2 = 95874 := by decide

theorem kernel_basis_cross_product :
    (-110 : Int) * (-51) - (-11) * 29 = 5929 ∧
    (-11 : Int) * 187 - 46 * (-51) = 289 ∧
    (46 : Int) * 29 - (-110) * 187 = 21904 := by decide

theorem normal_primitive : Nat.gcd (Nat.gcd 5929 289) 21904 = 1 := by decide

theorem transform_det : (-4 : Int) * (-5) - 3 * (-3) = 29 := by decide

theorem lattice_direction (m n : Int) (h : (m - 11 * n) % 29 = 0) :
    ∃ a b : Int, m = -4 * a + 3 * b ∧ n = -3 * a - 5 * b := by
  refine ⟨(-5 * m - 3 * n) / 29, (3 * m - 4 * n) / 29, ?_, ?_⟩
  all_goals omega

theorem transformed_basis :
    (-4 : Int) * 46 - 3 * 187 = -745 ∧
    (-4 : Int) * (-110) - 3 * 29 = 353 ∧
    (-4 : Int) * (-11) - 3 * (-51) = 197 ∧
    (3 : Int) * 46 - 5 * 187 = -797 ∧
    (3 : Int) * (-110) - 5 * 29 = -475 ∧
    (3 : Int) * (-11) - 5 * (-51) = 222 := by decide

def cubicCoeffs (a b : Int) : List Int :=
  [a^3,3*a^2*b,3*a*b^2,b^3]

def quadraticCoeffs (a b c : Int) : List Int :=
  [c*a^2,2*c*a*b,c*b^2]

def addCoeffs (a b : List Int) : List Int :=
  List.zipWith (·+·) a b

theorem cubic_direction_coefficients :
    addCoeffs (addCoeffs (cubicCoeffs (-745) (-797)) (cubicCoeffs 353 (-475)))
      (cubicCoeffs 197 222) =
    ([-143425,-586122,-456452,-238800] : List Int).map (fun c => 3*841*c) := by decide

theorem quadratic_direction_coefficients :
    addCoeffs (addCoeffs (quadraticCoeffs (-745) (-797) (-77))
      (quadraticCoeffs 353 (-475) (-17))) (quadraticCoeffs 197 222 148) =
    ([-46506,-86556,-54046] : List Int).map (fun c => 841*c) := by decide

theorem negative_discriminant_g2 :
    (86556 : Int)^2 - 4*46506*54046 < 0 := by decide

#print axioms cubic_direction_coefficients
#print axioms quadratic_direction_coefficients

end ThreeCubes114.Geometry
