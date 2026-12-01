module

public import Mathlib

@[expose] public section

namespace Phybook.linear_thermal_expansion

/-- Thermal expansion: `dL = alpha * L_0 * dT`. `dL`: change in length (m); `alpha`: measured
expansion coefficient (1/K); `L_0`: original length (m); `dT`: change in temperature (K). -/
def formula (ΔL α L_0 ΔT : ℝ) : Prop :=
  ΔL = α * L_0 * ΔT

end Phybook.linear_thermal_expansion
