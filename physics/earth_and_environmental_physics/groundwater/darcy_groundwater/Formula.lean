module

public import Mathlib

@[expose] public section

namespace Phybook.darcy_groundwater

/-- Darcy's law for groundwater: `Q = K * A * dh / L`. `Q`: volume flow rate (m^3/s); `K`: measured
hydraulic conductivity (m/s); `A`: whole area, including solid material (m^2); `dh`: drop in
water level (hydraulic head) (m); `L`: distance along the flow (m). -/
def formula (Q K A Δh L : ℝ) : Prop :=
  Q = K * A * Δh / L

end Phybook.darcy_groundwater
