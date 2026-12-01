module

public import Mathlib

@[expose] public section

namespace Phybook.coefficient_of_restitution

/-- Coefficient of restitution: `e = v_after / v_before`. `e`: coefficient of restitution;
`v_after`: relative speed just after the collision (m/s); `v_before`: relative speed just before
the collision (m/s). -/
def formula (e v_after v_before : ℝ) : Prop :=
  e = v_after / v_before

end Phybook.coefficient_of_restitution
