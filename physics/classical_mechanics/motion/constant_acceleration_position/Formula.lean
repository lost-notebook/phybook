module

public import Mathlib
public import physics.classical_mechanics.motion.instantaneous_velocity.Formula
public import physics.classical_mechanics.motion.constant_acceleration_velocity.Formula

@[expose] public section

namespace Phybook.constant_acceleration_position

/-- Position with constant acceleration: `x = x_0 + v_0 * t + a * t**2 / 2`. `x`: position at time t
(m); `x_0`: position at time zero (m); `v_0`: velocity at time zero (m/s); `a`: constant
acceleration (m/s^2); `t`: time since the start (s). -/
def formula (x x_0 v_0 a t : ℝ) : Prop :=
  x = x_0 + v_0 * t + a * t ^ 2 / 2

/-- Everything the result needs. -/
def assumptions (x x_0 v_0 a t : ℝ) (pos vel : ℝ → ℝ) : Prop :=
  Phybook.instantaneous_velocity.formula pos vel ∧
    (∀ s : ℝ, Phybook.constant_acceleration_velocity.formula (vel s) v_0 a s) ∧
    pos 0 = x_0 ∧ x = pos t

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (x x_0 v_0 a t : ℝ) (pos vel : ℝ → ℝ),
    assumptions x x_0 v_0 a t pos vel → formula x x_0 v_0 a t

end Phybook.constant_acceleration_position
