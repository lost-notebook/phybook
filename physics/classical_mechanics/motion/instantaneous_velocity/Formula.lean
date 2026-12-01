module

public import Mathlib

@[expose] public section

namespace Phybook.instantaneous_velocity

/-- Velocity `v` (m/s) is the derivative of position `x` (m) with respect to time (s), at every
moment. -/
def formula (x v : ℝ → ℝ) : Prop :=
  ∀ t : ℝ, HasDerivAt x (v t) t

end Phybook.instantaneous_velocity
