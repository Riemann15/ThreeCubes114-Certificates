import Stage2.Common
namespace Stage2.Orbit97
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def candidates : List Nat := [19, 17873, 187129, 3235013, 33870349, 707534749, 10301505839, 12231584153, 29991351959, 112008447721, 665566766783, 1864572556859, 5428434704579, 120467584787723, 184052759983811, 1103159411241211, 199671853434659191, 4171045733903018791]
def Q : List Int := [1, 0, -77728475713, -1091895339252347700]
def theta : List Int := [1, 115897, -64296361104]
def den : Nat := 367681
def witness_0 : Witness := ⟨19,1699,7,17,1675,984,485,364,77,183,1556,1,1079,851,70⟩
theorem field_0 : witnessField Q theta den witness_0 = true := by decide
theorem orbit_0 : orbitCheck witness_0 = true := by decide
def witness_1 : Witness := ⟨17873,1709,503,1407,1508,798,1046,599,499,924,140,1,1078,378,34⟩
theorem field_1 : witnessField Q theta den witness_1 = true := by decide
theorem orbit_1 : orbitCheck witness_1 = true := by decide
def witness_2 : Witness := ⟨187129,1699,7,17,1675,984,485,364,77,183,1556,1,166,145,1629⟩
theorem field_2 : witnessField Q theta den witness_2 = true := by decide
theorem orbit_2 : orbitCheck witness_2 = true := by decide
def witness_3 : Witness := ⟨3235013,1699,7,17,1675,984,485,364,77,183,1556,1,1528,1015,1200⟩
theorem field_3 : witnessField Q theta den witness_3 = true := by decide
theorem orbit_3 : orbitCheck witness_3 = true := by decide
def witness_4 : Witness := ⟨33870349,1973,5,302,1666,1489,1044,230,1435,1038,1207,1,990,1459,397⟩
theorem field_4 : witnessField Q theta den witness_4 = true := by decide
theorem orbit_4 : orbitCheck witness_4 = true := by decide
def witness_5 : Witness := ⟨707534749,1709,503,1407,1508,798,1046,599,499,924,140,1,848,1064,1471⟩
theorem field_5 : witnessField Q theta den witness_5 = true := by decide
theorem orbit_5 : orbitCheck witness_5 = true := by decide
def witness_6 : Witness := ⟨10301505839,1699,7,17,1675,984,485,364,77,183,1556,1,564,791,1205⟩
theorem field_6 : witnessField Q theta den witness_6 = true := by decide
theorem orbit_6 : orbitCheck witness_6 = true := by decide
def witness_7 : Witness := ⟨12231584153,1699,7,17,1675,984,485,364,77,183,1556,1,1352,346,140⟩
theorem field_7 : witnessField Q theta den witness_7 = true := by decide
theorem orbit_7 : orbitCheck witness_7 = true := by decide
def witness_8 : Witness := ⟨29991351959,1699,7,17,1675,984,485,364,77,183,1556,1,687,916,13⟩
theorem field_8 : witnessField Q theta den witness_8 = true := by decide
theorem orbit_8 : orbitCheck witness_8 = true := by decide
def witness_9 : Witness := ⟨112008447721,1699,7,17,1675,984,485,364,77,183,1556,1,1420,1008,1284⟩
theorem field_9 : witnessField Q theta den witness_9 = true := by decide
theorem orbit_9 : orbitCheck witness_9 = true := by decide
def witness_10 : Witness := ⟨665566766783,1699,7,17,1675,984,485,364,77,183,1556,1,315,776,572⟩
theorem field_10 : witnessField Q theta den witness_10 = true := by decide
theorem orbit_10 : orbitCheck witness_10 = true := by decide
def witness_11 : Witness := ⟨1864572556859,1699,7,17,1675,984,485,364,77,183,1556,1,739,392,371⟩
theorem field_11 : witnessField Q theta den witness_11 = true := by decide
theorem orbit_11 : orbitCheck witness_11 = true := by decide
def witness_12 : Witness := ⟨5428434704579,1699,7,17,1675,984,485,364,77,183,1556,1,487,835,1009⟩
theorem field_12 : witnessField Q theta den witness_12 = true := by decide
theorem orbit_12 : orbitCheck witness_12 = true := by decide
def witness_13 : Witness := ⟨120467584787723,1973,5,302,1666,1489,1044,230,1435,1038,1207,1,14,1397,538⟩
theorem field_13 : witnessField Q theta den witness_13 = true := by decide
theorem orbit_13 : orbitCheck witness_13 = true := by decide
def witness_14 : Witness := ⟨184052759983811,1699,7,17,1675,984,485,364,77,183,1556,1,920,794,190⟩
theorem field_14 : witnessField Q theta den witness_14 = true := by decide
theorem orbit_14 : orbitCheck witness_14 = true := by decide
def witness_15 : Witness := ⟨1103159411241211,1699,7,17,1675,984,485,364,77,183,1556,1,1498,116,584⟩
theorem field_15 : witnessField Q theta den witness_15 = true := by decide
theorem orbit_15 : orbitCheck witness_15 = true := by decide
def witness_16 : Witness := ⟨199671853434659191,1699,7,17,1675,984,485,364,77,183,1556,1,643,1315,1198⟩
theorem field_16 : witnessField Q theta den witness_16 = true := by decide
theorem orbit_16 : orbitCheck witness_16 = true := by decide
def witness_17 : Witness := ⟨4171045733903018791,2239,59,442,1738,568,2137,722,217,394,1211,1,2146,855,2226⟩
theorem field_17 : witnessField Q theta den witness_17 = true := by decide
theorem orbit_17 : orbitCheck witness_17 = true := by decide
def witnesses : List Witness := [witness_0,witness_1,witness_2,witness_3,witness_4,witness_5,witness_6,witness_7,witness_8,witness_9,witness_10,witness_11,witness_12,witness_13,witness_14,witness_15,witness_16,witness_17]
theorem witness_coverage : witnesses.map (fun w => w.d) = candidates := by decide
theorem all_orbits : witnesses.all orbitCheck = true := by
  simp [witnesses, orbit_0, orbit_1, orbit_2, orbit_3, orbit_4, orbit_5, orbit_6, orbit_7, orbit_8, orbit_9, orbit_10, orbit_11, orbit_12, orbit_13, orbit_14, orbit_15, orbit_16, orbit_17]
theorem all_fields : witnesses.all (witnessField Q theta den) = true := by
  simp [witnesses, field_0, field_1, field_2, field_3, field_4, field_5, field_6, field_7, field_8, field_9, field_10, field_11, field_12, field_13, field_14, field_15, field_16, field_17]
#print axioms all_orbits
#print axioms all_fields
#print axioms witness_coverage
end Stage2.Orbit97
