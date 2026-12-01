module

public import Mathlib
public import physics.fluid_dynamics.rotor_momentum_theory.hover_thrust.Formula

@[expose] public section

namespace Phybook.hover_air_speed

/-- Ideal hover air speed: `v_i = sqrt(T / (2 * rho * A))`. `v_i`: air speed through the rotor disk
(m/s); `T`: thrust (N); `rho`: air density (kg/m^3); `A`: rotor disk area (m^2). -/
def formula (v_i T ρ A : ℝ) : Prop :=
  v_i = Real.sqrt (T / (2 * ρ * A))

/-- Everything the result needs. -/
def assumptions (v_i T ρ A : ℝ) : Prop :=
  0 < T ∧ 0 < ρ ∧ 0 < A ∧ 0 ≤ v_i ∧ Phybook.hover_thrust.formula T ρ A v_i

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v_i T ρ A : ℝ),
    assumptions v_i T ρ A → formula v_i T ρ A

end Phybook.hover_air_speed
