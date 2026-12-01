module

public import Mathlib

@[expose] public section

namespace Phybook.newton_third_law

/-- Newton's third law: `F_AB = -F_BA`. `F_AB`: force of A on B along one direction (N); `F_BA`:
force of B on A along the same direction (N). -/
def formula (F_AB F_BA : ℝ) : Prop :=
  F_AB = -F_BA

end Phybook.newton_third_law
