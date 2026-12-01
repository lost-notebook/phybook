module

public import Mathlib

@[expose] public section

namespace Phybook.general_thrust

/-- General thrust equation: `F = m_e * v_e - m_i * v_0 + (p_e - p_0) * A_e`. `F`: thrust (N);
`m_e`: mass flow rate out (kg/s); `v_e`: average exhaust speed relative to the engine (m/s);
`m_i`: mass flow rate of air in (kg/s); `v_0`: speed of the incoming air relative to the engine
(m/s); `p_e`: average pressure at the exit (Pa); `p_0`: outside pressure (Pa); `A_e`: exit area
(m^2). -/
def formula (F m_e v_e m_i v_0 p_e p_0 A_e : ℝ) : Prop :=
  F = m_e * v_e - m_i * v_0 + (p_e - p_0) * A_e

end Phybook.general_thrust
