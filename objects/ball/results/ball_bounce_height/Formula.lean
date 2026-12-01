module

public import Mathlib
public import physics.classical_mechanics.motion.constant_acceleration_speed.Formula
public import physics.classical_mechanics.momentum.coefficient_of_restitution.Formula
public import objects.ball.results.ball_maximum_height.Formula

@[expose] public section

namespace Phybook.ball_bounce_height

/-- Ball: bounce height without air drag: `h_2 = e**2 * h_1`. `h_2`: height reached after the bounce
(m); `e`: coefficient of restitution between the ball and floor; `h_1`: height it was dropped
from (m). -/
def formula (h_2 e h_1 : ℝ) : Prop :=
  h_2 = e ^ 2 * h_1

/-- Everything the result needs. -/
def assumptions (h_2 e h_1 g v_1 v_2 : ℝ) : Prop :=
  0 < g ∧ 0 < v_1 ∧ 0 ≤ v_2 ∧ Phybook.constant_acceleration_speed.formula v_1 0 g h_1 0 ∧
    Phybook.coefficient_of_restitution.formula e v_2 v_1 ∧
    Phybook.ball_maximum_height.formula h_2 v_2 g

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (h_2 e h_1 g v_1 v_2 : ℝ),
    assumptions h_2 e h_1 g v_1 v_2 → formula h_2 e h_1

end Phybook.ball_bounce_height
