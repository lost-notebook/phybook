module

public import Mathlib

@[expose] public section

namespace Phybook.angular_velocity

/-- Angular velocity `ω` (rad/s) is the derivative of the angle `θ` (rad) with respect to time (s),
at every moment. -/
def formula (θ ω : ℝ → ℝ) : Prop :=
  ∀ t : ℝ, HasDerivAt θ (ω t) t

end Phybook.angular_velocity
