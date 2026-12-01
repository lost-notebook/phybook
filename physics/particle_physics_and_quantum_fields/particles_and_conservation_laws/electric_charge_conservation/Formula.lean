module

public import Mathlib

@[expose] public section

namespace Phybook.electric_charge_conservation

/-- Total electric charge is the same for the starting particles `x` and final particles `y`. -/
def formula {n k : ℕ} (x : Fin n → ℤ) (y : Fin k → ℤ) : Prop :=
  ∑ j, x j = ∑ j, y j

end Phybook.electric_charge_conservation
