module

public import Mathlib

@[expose] public section

namespace Phybook.hall_petch

/-- Hall–Petch relation: `sigma_y = sigma_0 + k_y / sqrt(d)`. `sigma_y`: yield strength (Pa);
`sigma_0`: measured constant (Pa); `k_y`: measured constant (Pa*m^0.5); `d`: average grain
diameter (m). -/
def formula (σ_y σ_0 k_y d : ℝ) : Prop :=
  σ_y = σ_0 + k_y / Real.sqrt d

end Phybook.hall_petch
