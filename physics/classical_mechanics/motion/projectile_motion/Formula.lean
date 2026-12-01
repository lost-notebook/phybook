module

public import Mathlib
public import physics.classical_mechanics.motion.constant_acceleration_position.Formula

@[expose] public section

namespace Phybook.projectile_motion

/-- Projectile motion without air drag: `x = x_0 + v_x * t; y = y_0 + v_y * t - g * t**2 / 2`. `x`:
horizontal position (m); `x_0`: starting horizontal position (m); `v_x`: starting horizontal
velocity (m/s); `y`: height (m); `y_0`: starting height (m); `v_y`: starting vertical velocity,
with up as positive (m/s); `g`: strength of gravity (m/s^2); `t`: time since launch (s). -/
def formula (x x_0 v_x y y_0 v_y g t : ℝ) : Prop :=
  x = x_0 + v_x * t ∧ y = y_0 + v_y * t - g * t ^ 2 / 2

/-- Everything the result needs. -/
def assumptions (x x_0 v_x y y_0 v_y g t : ℝ) : Prop :=
  0 < g ∧ 0 ≤ t ∧ Phybook.constant_acceleration_position.formula x x_0 v_x 0 t ∧
    Phybook.constant_acceleration_position.formula y y_0 v_y (-g) t

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (x x_0 v_x y y_0 v_y g t : ℝ),
    assumptions x x_0 v_x y y_0 v_y g t → formula x x_0 v_x y y_0 v_y g t

end Phybook.projectile_motion
