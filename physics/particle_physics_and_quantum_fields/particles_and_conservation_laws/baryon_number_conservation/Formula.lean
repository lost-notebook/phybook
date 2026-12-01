module

public import Mathlib

@[expose] public section

namespace Phybook.baryon_number_conservation

/-- Total baryon number is the same for the starting particles `x` and final particles `y`.
Quarks and antiquarks have thirds. -/
def formula {n k : ℕ} (x : Fin n → ℚ) (y : Fin k → ℚ) : Prop :=
  ∑ j, x j = ∑ j, y j

end Phybook.baryon_number_conservation
