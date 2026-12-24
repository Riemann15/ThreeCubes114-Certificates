import Stage2.Common
namespace Stage2.Orbit61
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def candidates : List Nat := [17, 143497, 743417, 1286281, 6025211, 405603629, 565489747, 1339645787, 1946143153, 6275182897, 40345631567, 50858806051, 855585987211, 2026884075731, 4773298954427, 17737213709429, 143755732181807, 7222001318048051, 13492040796793639, 4357929177364345397, 20413457725548775807]
def Q : List Int := [1, -1, -19955986332, -1260971046505512]
def theta : List Int := [0, 8, 485832]
def den : Nat := 1
def witness_0 : Witness := ⟨17,947,46,272,630,389,303,326,478,168,828,1,234,844,709⟩
theorem field_0 : witnessField Q theta den witness_0 = true := by decide
theorem orbit_0 : orbitCheck witness_0 = true := by decide
def witness_1 : Witness := ⟨143497,571,43,49,480,255,303,325,533,37,93,1,447,524,430⟩
theorem field_1 : witnessField Q theta den witness_1 = true := by decide
theorem orbit_1 : orbitCheck witness_1 = true := by decide
def witness_2 : Witness := ⟨743417,827,210,713,732,409,298,450,239,642,799,1,177,291,76⟩
theorem field_2 : witnessField Q theta den witness_2 = true := by decide
theorem orbit_2 : orbitCheck witness_2 = true := by decide
def witness_3 : Witness := ⟨1286281,571,43,49,480,255,303,325,533,37,93,1,282,96,81⟩
theorem field_3 : witnessField Q theta den witness_3 = true := by decide
theorem orbit_3 : orbitCheck witness_3 = true := by decide
def witness_4 : Witness := ⟨6025211,1013,106,406,502,440,814,569,945,111,880,1,355,785,668⟩
theorem field_4 : witnessField Q theta den witness_4 = true := by decide
theorem orbit_4 : orbitCheck witness_4 = true := by decide
def witness_5 : Witness := ⟨405603629,983,256,799,912,312,724,645,960,11,610,1,20,329,834⟩
theorem field_5 : witnessField Q theta den witness_5 = true := by decide
theorem orbit_5 : orbitCheck witness_5 = true := by decide
def witness_6 : Witness := ⟨565489747,947,46,272,630,389,303,326,478,168,828,1,329,903,147⟩
theorem field_6 : witnessField Q theta den witness_6 = true := by decide
theorem orbit_6 : orbitCheck witness_6 = true := by decide
def witness_7 : Witness := ⟨1339645787,947,46,272,630,389,303,326,478,168,828,1,137,189,239⟩
theorem field_7 : witnessField Q theta den witness_7 = true := by decide
theorem orbit_7 : orbitCheck witness_7 = true := by decide
def witness_8 : Witness := ⟨1946143153,947,46,272,630,389,303,326,478,168,828,1,326,390,514⟩
theorem field_8 : witnessField Q theta den witness_8 = true := by decide
theorem orbit_8 : orbitCheck witness_8 = true := by decide
def witness_9 : Witness := ⟨6275182897,827,210,713,732,409,298,450,239,642,799,1,790,276,547⟩
theorem field_9 : witnessField Q theta den witness_9 = true := by decide
theorem orbit_9 : orbitCheck witness_9 = true := by decide
def witness_10 : Witness := ⟨40345631567,827,210,713,732,409,298,450,239,642,799,1,304,215,767⟩
theorem field_10 : witnessField Q theta den witness_10 = true := by decide
theorem orbit_10 : orbitCheck witness_10 = true := by decide
def witness_11 : Witness := ⟨50858806051,1093,11,219,864,628,106,894,692,18,260,1,652,875,69⟩
theorem field_11 : witnessField Q theta den witness_11 = true := by decide
theorem orbit_11 : orbitCheck witness_11 = true := by decide
def witness_12 : Witness := ⟨855585987211,971,417,755,771,755,546,674,748,491,38,1,19,305,941⟩
theorem field_12 : witnessField Q theta den witness_12 = true := by decide
theorem orbit_12 : orbitCheck witness_12 = true := by decide
def witness_13 : Witness := ⟨2026884075731,947,46,272,630,389,303,326,478,168,828,1,730,124,595⟩
theorem field_13 : witnessField Q theta den witness_13 = true := by decide
theorem orbit_13 : orbitCheck witness_13 = true := by decide
def witness_14 : Witness := ⟨4773298954427,827,210,713,732,409,298,450,239,642,799,1,420,806,45⟩
theorem field_14 : witnessField Q theta den witness_14 = true := by decide
theorem orbit_14 : orbitCheck witness_14 = true := by decide
def witness_15 : Witness := ⟨17737213709429,571,43,49,480,255,303,325,533,37,93,1,531,246,162⟩
theorem field_15 : witnessField Q theta den witness_15 = true := by decide
theorem orbit_15 : orbitCheck witness_15 = true := by decide
def witness_16 : Witness := ⟨143755732181807,571,43,49,480,255,303,325,533,37,93,1,215,44,199⟩
theorem field_16 : witnessField Q theta den witness_16 = true := by decide
theorem orbit_16 : orbitCheck witness_16 = true := by decide
def witness_17 : Witness := ⟨7222001318048051,971,417,755,771,755,546,674,748,491,38,1,302,754,752⟩
theorem field_17 : witnessField Q theta den witness_17 = true := by decide
theorem orbit_17 : orbitCheck witness_17 = true := by decide
def witness_18 : Witness := ⟨13492040796793639,827,210,713,732,409,298,450,239,642,799,1,293,479,262⟩
theorem field_18 : witnessField Q theta den witness_18 = true := by decide
theorem orbit_18 : orbitCheck witness_18 = true := by decide
def witness_19 : Witness := ⟨4357929177364345397,971,417,755,771,755,546,674,748,491,38,1,171,548,367⟩
theorem field_19 : witnessField Q theta den witness_19 = true := by decide
theorem orbit_19 : orbitCheck witness_19 = true := by decide
def witness_20 : Witness := ⟨20413457725548775807,571,43,49,480,255,303,325,533,37,93,1,44,349,315⟩
theorem field_20 : witnessField Q theta den witness_20 = true := by decide
theorem orbit_20 : orbitCheck witness_20 = true := by decide
def witnesses : List Witness := [witness_0,witness_1,witness_2,witness_3,witness_4,witness_5,witness_6,witness_7,witness_8,witness_9,witness_10,witness_11,witness_12,witness_13,witness_14,witness_15,witness_16,witness_17,witness_18,witness_19,witness_20]
theorem witness_coverage : witnesses.map (fun w => w.d) = candidates := by decide
theorem all_orbits : witnesses.all orbitCheck = true := by
  simp [witnesses, orbit_0, orbit_1, orbit_2, orbit_3, orbit_4, orbit_5, orbit_6, orbit_7, orbit_8, orbit_9, orbit_10, orbit_11, orbit_12, orbit_13, orbit_14, orbit_15, orbit_16, orbit_17, orbit_18, orbit_19, orbit_20]
theorem all_fields : witnesses.all (witnessField Q theta den) = true := by
  simp [witnesses, field_0, field_1, field_2, field_3, field_4, field_5, field_6, field_7, field_8, field_9, field_10, field_11, field_12, field_13, field_14, field_15, field_16, field_17, field_18, field_19, field_20]
#print axioms all_orbits
#print axioms all_fields
#print axioms witness_coverage
end Stage2.Orbit61
