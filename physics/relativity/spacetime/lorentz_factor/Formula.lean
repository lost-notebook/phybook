module

public import Mathlib

@[expose] public section

namespace Phybook.lorentz_factor

/-- Lorentz factor: `gam = 1 / sqrt(1 - v**2 / c_0**2)`. `gam`: Lorentz factor; `v`: speed between
reference frames (m/s); `c_0`: speed of light in empty space (m/s). -/
def formula (γ v c_0 : ℝ) : Prop :=
  γ = 1 / Real.sqrt (1 - v ^ 2 / c_0 ^ 2)

end Phybook.lorentz_factor
