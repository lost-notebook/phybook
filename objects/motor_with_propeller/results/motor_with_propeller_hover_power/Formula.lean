module

public import Mathlib
public import objects.motor_with_propeller.results.motor_with_propeller_hover_condition.Formula
public import physics.fluid_dynamics.rotor_momentum_theory.ideal_hover_power.Formula

@[expose] public section

namespace Phybook.motor_with_propeller_hover_power

/-- Motor with propeller: ideal hover power: `P = W * sqrt(W / (2 * rho * A))`. `P`: ideal power
given to the air (W); `W`: weight of everything being lifted (N); `rho`: air density (kg/m^3);
`A`: propeller disk area (m^2). -/
def formula (P W ρ A : ℝ) : Prop :=
  P = W * Real.sqrt (W / (2 * ρ * A))

/-- Everything the result needs. -/
def assumptions (P W ρ A T : ℝ) : Prop :=
  0 < W ∧ 0 < ρ ∧ 0 < A ∧ Phybook.motor_with_propeller_hover_condition.formula T W ∧
    Phybook.ideal_hover_power.formula P T ρ A

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (P W ρ A T : ℝ),
    assumptions P W ρ A T → formula P W ρ A

end Phybook.motor_with_propeller_hover_power
