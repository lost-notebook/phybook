module

public import Mathlib

@[expose] public section

namespace Phybook.lift_to_drag_ratio

/-- Lift-to-drag ratio: `r_LD = L / F_d`. `r_LD`: lift-to-drag ratio; `L`: size of the lift (N);
`F_d`: size of the total drag (N). -/
def formula (r_LD L F_d : ℝ) : Prop :=
  r_LD = L / F_d

end Phybook.lift_to_drag_ratio
