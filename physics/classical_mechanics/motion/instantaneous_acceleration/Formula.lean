module

public import Mathlib

@[expose] public section

namespace Phybook.instantaneous_acceleration

/-- Acceleration `a` (m/s²) is the derivative of velocity `v` (m/s) with respect to time (s), at
every moment. -/
def formula (v a : ℝ → ℝ) : Prop :=
  ∀ t : ℝ, HasDerivAt v (a t) t

end Phybook.instantaneous_acceleration
