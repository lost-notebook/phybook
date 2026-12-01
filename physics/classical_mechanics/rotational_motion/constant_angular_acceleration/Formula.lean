module

public import Mathlib
public import physics.classical_mechanics.rotational_motion.angular_velocity.Formula
public import physics.classical_mechanics.rotational_motion.angular_acceleration.Formula
public import physics.classical_mechanics.motion.constant_acceleration_velocity.Formula
public import physics.classical_mechanics.motion.constant_acceleration_position.Formula

@[expose] public section

namespace Phybook.constant_angular_acceleration

/-- Spin with constant angular acceleration: `omega = omega_0 + alpha * t; theta = theta_0 + omega_0
* t + alpha * t**2 / 2`. `omega`: angular velocity at time t (rad/s); `omega_0`: angular
velocity at time zero (rad/s); `alpha`: constant angular acceleration (rad/s^2); `t`: time since
the start (s); `theta`: angle at time t (rad); `theta_0`: angle at time zero (rad). -/
def formula (ω ω_0 α t θ θ_0 : ℝ) : Prop :=
  ω = ω_0 + α * t ∧ θ = θ_0 + ω_0 * t + α * t ^ 2 / 2

/-- Everything the result needs. -/
def assumptions (ω ω_0 α t θ θ_0 : ℝ) (ang vel : ℝ → ℝ) : Prop :=
  Phybook.angular_velocity.formula ang vel ∧
    Phybook.angular_acceleration.formula vel (fun _ => α) ∧
    ang 0 = θ_0 ∧ vel 0 = ω_0 ∧ ω = vel t ∧ θ = ang t

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (ω ω_0 α t θ θ_0 : ℝ) (ang vel : ℝ → ℝ),
    assumptions ω ω_0 α t θ θ_0 ang vel → formula ω ω_0 α t θ θ_0

end Phybook.constant_angular_acceleration
