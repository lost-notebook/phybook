module

public import Mathlib
public import physics.fluid_dynamics.fluid_flow.mass_flow_rate.Formula

@[expose] public section

namespace Phybook.continuity_equation

/-- Continuity equation: `A_1 * v_1 = A_2 * v_2`. `A_1`: area at point 1 (m^2); `v_1`: average speed
at point 1 (m/s); `A_2`: area at point 2 (m^2); `v_2`: average speed at point 2 (m/s). -/
def formula (A_1 v_1 A_2 v_2 : ℝ) : Prop :=
  A_1 * v_1 = A_2 * v_2

/-- Everything the result needs. -/
def assumptions (A_1 v_1 A_2 v_2 ρ m_dot : ℝ) : Prop :=
  0 < ρ ∧ Phybook.mass_flow_rate.formula m_dot ρ A_1 v_1 ∧
    Phybook.mass_flow_rate.formula m_dot ρ A_2 v_2

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (A_1 v_1 A_2 v_2 ρ m_dot : ℝ),
    assumptions A_1 v_1 A_2 v_2 ρ m_dot → formula A_1 v_1 A_2 v_2

end Phybook.continuity_equation
