module

public import Mathlib
public import physics.classical_mechanics.motion.constant_acceleration_speed.Formula

@[expose] public section

namespace Phybook.ball_maximum_height

/-- Ball: maximum height without air drag: `h = v_y**2 / (2 * g)`. `h`: highest point above the
launch point (m); `v_y`: upward launch velocity (m/s); `g`: strength of gravity (m/s^2). -/
def formula (h v_y g : ℝ) : Prop :=
  h = v_y ^ 2 / (2 * g)

/-- Everything the result needs. -/
def assumptions (h v_y g : ℝ) : Prop :=
  0 < g ∧ 0 ≤ v_y ∧ Phybook.constant_acceleration_speed.formula 0 v_y (-g) h 0

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (h v_y g : ℝ),
    assumptions h v_y g → formula h v_y g

end Phybook.ball_maximum_height
