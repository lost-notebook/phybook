module

public import Mathlib

@[expose] public section

namespace Phybook.specific_impulse

/-- Specific impulse: `I_sp = F / (m_p * g_0)`. `I_sp`: specific impulse (s); `F`: thrust (N);
`m_p`: mass flow rate of propellant (kg/s); `g_0`: standard gravity, 9.80665 m/s² (m/s^2). -/
def formula (I_sp F m_p g_0 : ℝ) : Prop :=
  I_sp = F / (m_p * g_0)

end Phybook.specific_impulse
