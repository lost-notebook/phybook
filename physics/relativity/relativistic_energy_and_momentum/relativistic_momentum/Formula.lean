module

public import Mathlib

@[expose] public section

namespace Phybook.relativistic_momentum

/-- Relativistic momentum: `p = gam * m * v`. `p`: momentum (kg*m/s); `gam`: Lorentz factor; `m`:
rest mass (kg); `v`: velocity (m/s). -/
def formula (p γ m v : ℝ) : Prop :=
  p = γ * m * v

end Phybook.relativistic_momentum
