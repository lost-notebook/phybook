module

public import Mathlib
public import physics.fluid_dynamics.rotor_momentum_theory.rotor_disk_power.Formula
public import physics.fluid_dynamics.rotor_momentum_theory.hover_air_speed.Formula

@[expose] public section

namespace Phybook.ideal_hover_power

/-- Ideal hover power: `P = T * sqrt(T / (2 * rho * A))`. `P`: ideal power given to the air (W);
`T`: thrust (N); `rho`: air density (kg/m^3); `A`: rotor disk area (m^2). -/
def formula (P T ρ A : ℝ) : Prop :=
  P = T * Real.sqrt (T / (2 * ρ * A))

/-- Everything the result needs. -/
def assumptions (P T ρ A v_i : ℝ) : Prop :=
  0 < T ∧ 0 < ρ ∧ 0 < A ∧ Phybook.rotor_disk_power.formula P T v_i ∧
    Phybook.hover_air_speed.formula v_i T ρ A

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (P T ρ A v_i : ℝ),
    assumptions P T ρ A v_i → formula P T ρ A

end Phybook.ideal_hover_power
