import Stage2.Common
namespace Stage2.Sieve61
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def cfg : Cfg := ⟨61,(77,101,290),(1713,-1177,22),(-643,-2553,355),(304224,-1457504,-1870586,-1510443),(98362,118756,195292),[(2, 3), (17, 1), (19, 2), (23, 1), (61, 2), (89, 1), (367, 1), (8353, 1), (65011, 1), (67699, 1)],2,7⟩
def candidates : List Nat := [17, 143497, 743417, 1286281, 6025211, 405603629, 565489747, 1339645787, 1946143153, 6275182897, 40345631567, 50858806051, 855585987211, 2026884075731, 4773298954427, 17737213709429, 143755732181807, 7222001318048051, 13492040796793639, 4357929177364345397, 20413457725548775807]
theorem resultant_check : resultant cfg = 5045465822894050861123709128 := by decide
theorem factor_check : (cfg.fac.map (fun pe => pe.1^pe.2)).foldl (·*·) 1 = resultant cfg ∧ cfg.fac.all (fun pe => boundedTrial pe.1) = true := by decide
theorem table_2_0 : covers cfg 2 0 [1] = true := by decide
theorem table_2_1 : covers cfg 2 1 [] = true := by decide
theorem table_2_2 : covers cfg 2 2 [] = true := by decide
theorem table_2_3 : covers cfg 2 3 [] = true := by decide
theorem table_3_0 : covers cfg 3 0 [1] = true := by decide
theorem table_7_0 : covers cfg 7 0 [2] = true := by decide
theorem table_19_0 : covers cfg 19 0 [1, 7, 11] = true := by decide
theorem table_19_1 : covers cfg 19 1 [7] = true := by decide
theorem table_19_2 : covers cfg 19 2 [] = true := by decide
theorem table_61_1 : covers cfg 61 1 [] = true := by decide
theorem table_61_2 : covers cfg 61 2 [] = true := by decide
theorem geometry_check : geometryCheck cfg = true := by decide
theorem sieve_exact : (reducedLast cfg).all candidates.contains = true ∧ candidates.all (reducedLast cfg).contains = true := by decide
#print axioms sieve_exact
#print axioms geometry_check
end Stage2.Sieve61
