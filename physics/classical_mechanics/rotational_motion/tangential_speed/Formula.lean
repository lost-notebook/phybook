module

public import Mathlib
public import physics.classical_mechanics.rotational_motion.angular_velocity.Formula
public import physics.classical_mechanics.motion.instantaneous_velocity.Formula

@[expose] public section

namespace Phybook.tangential_speed

/-- Speed of a point on a spinning object: `v = r * omega`. `v`: velocity along the circle (m/s);
`r`: distance from the axis (m); `omega`: angular velocity (rad/s). -/
def formula (v r ω : ℝ) : Prop :=
  v = r * ω

/-- Everything the result needs. -/
def assumptions (v r ω t : ℝ) (θ ang s vel : ℝ → ℝ) : Prop :=
  0 < r ∧ s = (fun u => r * θ u) ∧ Phybook.angular_velocity.formula θ ang ∧
    Phybook.instantaneous_velocity.formula s vel ∧ v = vel t ∧ ω = ang t

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v r ω t : ℝ) (θ ang s vel : ℝ → ℝ),
    assumptions v r ω t θ ang s vel → formula v r ω

end Phybook.tangential_speed
