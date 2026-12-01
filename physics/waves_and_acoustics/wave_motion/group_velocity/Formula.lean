module

public import Mathlib

@[expose] public section

namespace Phybook.group_velocity

/-- Group velocity `v_g` (m/s) is the derivative of angular frequency `ω` (rad/s) with respect to
wave number, at a chosen wave number `k` (rad/m). -/
def formula (v_g : ℝ) (ω : ℝ → ℝ) (k : ℝ) : Prop :=
  HasDerivAt ω v_g k

end Phybook.group_velocity
