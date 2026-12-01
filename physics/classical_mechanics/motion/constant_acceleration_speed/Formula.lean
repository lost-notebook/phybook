module

public import Mathlib
public import physics.classical_mechanics.motion.constant_acceleration_velocity.Formula
public import physics.classical_mechanics.motion.constant_acceleration_position.Formula

@[expose] public section

namespace Phybook.constant_acceleration_speed

/-- Velocity and position with constant acceleration: `v**2 = v_0**2 + 2 * a * (x - x_0)`. `v`:
velocity at position x (m/s); `v_0`: starting velocity (m/s); `a`: constant acceleration
(m/s^2); `x`: position (m); `x_0`: starting position (m). -/
def formula (v v_0 a x x_0 : ℝ) : Prop :=
  v ^ 2 = v_0 ^ 2 + 2 * a * (x - x_0)

/-- Everything the result needs. -/
def assumptions (v v_0 a x x_0 t : ℝ) : Prop :=
  Phybook.constant_acceleration_velocity.formula v v_0 a t ∧
    Phybook.constant_acceleration_position.formula x x_0 v_0 a t

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v v_0 a x x_0 t : ℝ),
    assumptions v v_0 a x x_0 t → formula v v_0 a x x_0

end Phybook.constant_acceleration_speed
