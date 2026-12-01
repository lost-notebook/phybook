module

public import Mathlib

@[expose] public section

namespace Phybook.mechanical_power

/-- Power from a moving force: `P = F * v`. `P`: power supplied by the force (W); `F`: part of the
force along the motion (N); `v`: velocity along the same direction (m/s). -/
def formula (P F v : ℝ) : Prop :=
  P = F * v

end Phybook.mechanical_power
