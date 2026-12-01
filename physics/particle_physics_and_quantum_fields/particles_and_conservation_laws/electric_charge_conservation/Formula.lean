module

public import Mathlib

@[expose] public section

namespace Phybook.electric_charge_conservation

/-- Total electric charge is the same for the starting particles `x` and final particles `y`.
Charges are divided by the proton's charge, so quarks can have thirds. -/
def formula {n k : ℕ} (x : Fin n → ℚ) (y : Fin k → ℚ) : Prop :=
  ∑ j, x j = ∑ j, y j

end Phybook.electric_charge_conservation
