import Stage2.Sieve61
import Stage2.Sieve97
import Stage2.Orbit61
import Stage2.Orbit97

namespace Stage2
theorem coverage61 : Sieve61.candidates = Orbit61.candidates := by decide
theorem coverage97 : Sieve97.candidates = Orbit97.candidates := by decide
#print axioms coverage61
#print axioms coverage97
end Stage2
