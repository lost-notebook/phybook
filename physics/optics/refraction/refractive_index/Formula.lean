module

public import Mathlib

@[expose] public section

namespace Phybook.refractive_index

/-- Refractive index: `n = c_0 / v`. `n`: refractive index; `c_0`: speed of light in empty space
(m/s); `v`: phase speed of light in the material (m/s). -/
def formula (n c_0 v : ℝ) : Prop :=
  n = c_0 / v

end Phybook.refractive_index
