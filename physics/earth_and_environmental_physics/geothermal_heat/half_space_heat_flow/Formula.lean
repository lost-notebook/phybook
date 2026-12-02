module

public import Mathlib

@[expose] public section

namespace Phybook.half_space_heat_flow

/-- Heat flow from cooling ocean floor: `q = k * (T_m - T_s) / sqrt(pi * kappa * t)`. `q`: heat
flowing out through each square metre of sea floor (W/m^2); `k`: thermal conductivity of the
rock (W/(m*K)); `T_m`: temperature of the mantle (K); `T_s`: temperature at the sea floor (K);
`kappa`: thermal diffusivity of the rock (m^2/s); `t`: age of the sea floor (s). -/
def formula (q k T_m T_s κ t : ℝ) : Prop :=
  q = k * (T_m - T_s) / Real.sqrt (Real.pi * κ * t)

end Phybook.half_space_heat_flow
