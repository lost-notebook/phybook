module

public import Mathlib

@[expose] public section

namespace Phybook.red_giant_core_growth

/-- Red giant luminosity and core growth: `Lum = eps * mdot * c_0**2`. `Lum`: star's luminosity (W);
`eps`: fraction of rest energy released, about 0.007 for hydrogen; `mdot`: rate hydrogen burns
and the helium core grows (kg/s); `c_0`: speed of light in empty space (m/s). -/
def formula (Lum ε mdot c_0 : ℝ) : Prop :=
  Lum = ε * mdot * c_0 ^ 2

end Phybook.red_giant_core_growth
