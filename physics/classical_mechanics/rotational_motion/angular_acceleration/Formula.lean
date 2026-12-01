module

public import Mathlib

@[expose] public section

namespace Phybook.angular_acceleration

/-- Angular acceleration `α` (rad/s²) is the derivative of angular velocity `ω` (rad/s) with respect
to time (s), at every moment. -/
def formula (ω α : ℝ → ℝ) : Prop :=
  ∀ t : ℝ, HasDerivAt ω (α t) t

end Phybook.angular_acceleration
