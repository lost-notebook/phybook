module

public import Mathlib
public import physics.classical_mechanics.rotational_motion.tangential_speed.Formula
public import physics.fluid_dynamics.viscosity.newton_viscosity.Formula
public import physics.classical_mechanics.rotational_motion.torque.Formula

@[expose] public section

namespace Phybook.petrov_bearing_torque

/-- Bearing friction (Petrov): `tau_b = 2 * pi * mu * r**3 * b * omega / c`. `tau_b`: friction
torque (N*m); `mu`: dynamic viscosity of the oil (Pa*s); `r`: shaft radius (m); `b`: bearing
width (m); `omega`: angular speed (rad/s); `c`: gap between the shaft and bearing, measured
outward from the shaft (m). -/
def formula (τ_b μ r b ω c : ℝ) : Prop :=
  τ_b = 2 * Real.pi * μ * r ^ 3 * b * ω / c

/-- Everything the result needs. -/
def assumptions (τ_b μ r b ω c τ v F θ : ℝ) : Prop :=
  0 < r ∧ 0 < b ∧ 0 < c ∧ θ = Real.pi / 2 ∧ Phybook.tangential_speed.formula v r ω ∧
    Phybook.newton_viscosity.formula τ μ v c ∧ F = τ * (2 * Real.pi * r * b) ∧
    Phybook.torque.formula τ_b r F θ

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (τ_b μ r b ω c τ v F θ : ℝ),
    assumptions τ_b μ r b ω c τ v F θ → formula τ_b μ r b ω c

end Phybook.petrov_bearing_torque
