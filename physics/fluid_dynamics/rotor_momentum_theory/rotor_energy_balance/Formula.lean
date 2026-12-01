module

public import Mathlib

@[expose] public section

namespace Phybook.rotor_energy_balance

/-- Rotor energy balance: `T * v_i = m_dot * w**2 / 2`. `T`: thrust (N); `v_i`: air speed through
the rotor disk (m/s); `m_dot`: mass of air passing through the rotor each second (kg/s); `w`:
air speed far below the rotor (m/s). -/
def formula (T v_i m_dot w : ℝ) : Prop :=
  T * v_i = m_dot * w ^ 2 / 2

end Phybook.rotor_energy_balance
