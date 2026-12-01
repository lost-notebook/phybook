module

public import Mathlib

@[expose] public section

namespace Phybook.potential_temperature

/-- Potential temperature: `theta = T * (p_0 / p)**kap`. `theta`: potential temperature (K); `T`:
actual absolute temperature (K); `p_0`: reference pressure, usually 100 000 Pa (Pa); `p`: actual
pressure (Pa); `kap`: specific gas constant divided by c_p, about 0.286 for dry air. -/
def formula (θ T p_0 p κ : ℝ) : Prop :=
  θ = T * (p_0 / p) ^ κ

end Phybook.potential_temperature
