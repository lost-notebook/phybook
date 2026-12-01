module

public import Mathlib

@[expose] public section

namespace Phybook.thermal_resistance

/-- Thermal resistance: `R_t = dT / q`. `R_t`: thermal resistance (K/W); `dT`: temperature
difference (K); `q`: heat flow (W). -/
def formula (R_t ΔT q : ℝ) : Prop :=
  R_t = ΔT / q

end Phybook.thermal_resistance
