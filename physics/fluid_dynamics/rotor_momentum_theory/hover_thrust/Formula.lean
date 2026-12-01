module

public import Mathlib
public import physics.fluid_dynamics.fluid_flow.mass_flow_rate.Formula
public import physics.fluid_dynamics.rotor_momentum_theory.rotor_momentum_balance.Formula
public import physics.fluid_dynamics.rotor_momentum_theory.far_wake_speed.Formula

@[expose] public section

namespace Phybook.hover_thrust

/-- Ideal hover thrust: `T = 2 * rho * A * v_i**2`. `T`: thrust (N); `rho`: air density (kg/m^3);
`A`: rotor disk area (m^2); `v_i`: air speed through the rotor disk (m/s). -/
def formula (T ρ A v_i : ℝ) : Prop :=
  T = 2 * ρ * A * v_i ^ 2

/-- Everything the result needs. -/
def assumptions (T ρ A v_i m_dot w : ℝ) : Prop :=
  0 < ρ ∧ 0 < A ∧ 0 < v_i ∧ Phybook.mass_flow_rate.formula m_dot ρ A v_i ∧
    Phybook.rotor_momentum_balance.formula T m_dot w ∧ Phybook.far_wake_speed.formula w v_i

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (T ρ A v_i m_dot w : ℝ),
    assumptions T ρ A v_i m_dot w → formula T ρ A v_i

end Phybook.hover_thrust
