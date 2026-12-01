module

public import Mathlib

@[expose] public section

namespace Phybook.relative_velocity

/-- Relative velocity: `v_AC = v_AB + v_BC`. `v_AC`: velocity of A measured from C (m/s); `v_AB`:
velocity of A measured from B (m/s); `v_BC`: velocity of B measured from C (m/s). -/
def formula (v_AC v_AB v_BC : ℝ) : Prop :=
  v_AC = v_AB + v_BC

end Phybook.relative_velocity
