module

public import Mathlib

@[expose] public section

namespace Phybook.hill_muscle

/-- Muscle speed and force (Hill): `v / v_max = (1 - F / F_max) / (1 + C * F / F_max)`. `v`: speed
at which the muscle gets shorter (m/s); `v_max`: measured highest shortening speed (m/s); `F`:
muscle force (N); `F_max`: measured largest force at constant length (N); `C`: measured curve
constant. -/
def formula (v v_max F F_max C : ℝ) : Prop :=
  v / v_max = (1 - F / F_max) / (1 + C * (F / F_max))

end Phybook.hill_muscle
