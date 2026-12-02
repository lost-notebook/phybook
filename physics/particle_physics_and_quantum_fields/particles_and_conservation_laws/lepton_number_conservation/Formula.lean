module

public import Mathlib

@[expose] public section

namespace Phybook.lepton_number_conservation

/-- Lepton number of one family is the same for the starting particles `x` and the final particles
`y`. Check each family separately. -/
def formula {n k : ℕ} (x : Fin n → ℤ) (y : Fin k → ℤ) : Prop :=
  ∑ j, x j = ∑ j, y j

end Phybook.lepton_number_conservation
