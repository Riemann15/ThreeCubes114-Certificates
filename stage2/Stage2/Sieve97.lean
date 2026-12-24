import Stage2.Common
namespace Stage2.Sieve97
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def cfg : Cfg := ⟨97,(80,119,467),(-3859,435,85),(134,-5497,353),(-2032977,101806,1390764,-5882896),(129370,-66300,388506),[(2, 3), (19, 2), (61, 1), (97, 2), (181, 1), (199, 1), (293, 1), (547, 1), (187129, 1), (176677, 1)],4,1⟩
def candidates : List Nat := [19, 17873, 187129, 3235013, 33870349, 707534749, 10301505839, 12231584153, 29991351959, 112008447721, 665566766783, 1864572556859, 5428434704579, 120467584787723, 184052759983811, 1103159411241211, 199671853434659191, 4171045733903018791]
theorem resultant_check : resultant cfg = 316357549936184898864288531304 := by decide
theorem factor_check : (cfg.fac.map (fun pe => pe.1^pe.2)).foldl (·*·) 1 = resultant cfg ∧ cfg.fac.all (fun pe => boundedTrial pe.1) = true := by decide
theorem table_2_0 : covers cfg 2 0 [1] = true := by decide
theorem table_2_1 : covers cfg 2 1 [] = true := by decide
theorem table_2_2 : covers cfg 2 2 [] = true := by decide
theorem table_2_3 : covers cfg 2 3 [] = true := by decide
theorem table_3_0 : covers cfg 3 0 [1] = true := by decide
theorem table_7_0 : covers cfg 7 0 [4] = true := by decide
theorem table_19_0 : covers cfg 19 0 [1, 7, 11] = true := by decide
theorem table_19_1 : covers cfg 19 1 [1] = true := by decide
theorem table_19_2 : covers cfg 19 2 [] = true := by decide
theorem table_97_1 : covers cfg 97 1 [] = true := by decide
theorem table_97_2 : covers cfg 97 2 [] = true := by decide
theorem geometry_check : geometryCheck cfg = true := by decide
theorem sieve_exact : (reducedLast cfg).all candidates.contains = true ∧ candidates.all (reducedLast cfg).contains = true := by decide
#print axioms sieve_exact
#print axioms geometry_check
end Stage2.Sieve97
