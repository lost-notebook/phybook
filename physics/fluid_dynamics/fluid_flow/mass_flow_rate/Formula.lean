module

public import Mathlib

@[expose] public section

namespace Phybook.mass_flow_rate

/-- Mass flow rate: `m_dot = rho * A * v`. `m_dot`: mass passing each second (kg/s); `rho`: fluid
density (kg/m^3); `A`: area the fluid passes through (m^2); `v`: fluid speed straight through
the area (m/s). -/
def formula (m_dot ρ A v : ℝ) : Prop :=
  m_dot = ρ * A * v

end Phybook.mass_flow_rate
