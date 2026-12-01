module

public import Mathlib
public import physics.fluid_dynamics.rotor_momentum_theory.rotor_momentum_balance.Formula
public import physics.fluid_dynamics.rotor_momentum_theory.rotor_energy_balance.Formula

@[expose] public section

namespace Phybook.far_wake_speed

/-- Far wake speed in hover: `w = 2 * v_i`. `w`: air speed far below the rotor (m/s); `v_i`: air
speed through the rotor disk (m/s). -/
def formula (w v_i : ℝ) : Prop :=
  w = 2 * v_i

/-- Everything the result needs. -/
def assumptions (T m_dot w v_i : ℝ) : Prop :=
  0 < T ∧ Phybook.rotor_momentum_balance.formula T m_dot w ∧
    Phybook.rotor_energy_balance.formula T v_i m_dot w

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (T m_dot w v_i : ℝ),
    assumptions T m_dot w v_i → formula w v_i

end Phybook.far_wake_speed
