module

public import Mathlib

@[expose] public section

namespace Phybook.rotor_momentum_balance

/-- Rotor momentum balance: `T = m_dot * w`. `T`: thrust (N); `m_dot`: mass of air passing through
the rotor each second (kg/s); `w`: air speed far below the rotor (m/s). -/
def formula (T m_dot w : ℝ) : Prop :=
  T = m_dot * w

end Phybook.rotor_momentum_balance
