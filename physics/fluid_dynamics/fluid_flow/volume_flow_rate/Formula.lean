module

public import Mathlib

@[expose] public section

namespace Phybook.volume_flow_rate

/-- Volume flow rate: `Q = A * v`. `Q`: volume passing each second (m^3/s); `A`: area the fluid
passes through (m^2); `v`: average fluid speed straight through the area (m/s). -/
def formula (Q A v : ℝ) : Prop :=
  Q = A * v

end Phybook.volume_flow_rate
