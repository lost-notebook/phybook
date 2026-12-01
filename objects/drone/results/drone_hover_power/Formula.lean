module

public import Mathlib
public import objects.drone.results.drone_rotor_thrust.Formula
public import physics.fluid_dynamics.rotor_momentum_theory.ideal_hover_power.Formula

@[expose] public section

namespace Phybook.drone_hover_power

/-- Drone: ideal hover power: `P = W * sqrt(W / (8 * rho * A))`. `P`: total ideal power given to the
air (W); `W`: total weight (N); `rho`: air density (kg/m^3); `A`: disk area of one propeller
(m^2). -/
def formula (P W ρ A : ℝ) : Prop :=
  P = W * Real.sqrt (W / (8 * ρ * A))

/-- Everything the result needs. -/
def assumptions (P W ρ A T_r P_r : ℝ) : Prop :=
  0 < W ∧ 0 < ρ ∧ 0 < A ∧ Phybook.drone_rotor_thrust.formula T_r W ∧
    Phybook.ideal_hover_power.formula P_r T_r ρ A ∧ P = 4 * P_r

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (P W ρ A T_r P_r : ℝ),
    assumptions P W ρ A T_r P_r → formula P W ρ A

end Phybook.drone_hover_power
