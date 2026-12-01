module

public import Mathlib

@[expose] public section

namespace Phybook.group_velocity

/-- Group velocity `v_g` (m/s) is the derivative of angular frequency `ω` (rad/s) with respect to
wave number (rad/m). -/
def formula (v_g ω : ℝ → ℝ) : Prop :=
  ∀ k : ℝ, HasDerivAt ω (v_g k) k

end Phybook.group_velocity
