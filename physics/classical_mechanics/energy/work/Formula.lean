module

public import Mathlib

@[expose] public section

namespace Phybook.work

/-- Work: `W_F = F * d * cos(theta)`. `W_F`: work done by the force (J); `F`: size of the force (N);
`d`: size of the displacement (m); `theta`: angle between the force and the displacement (rad). -/
def formula (W_F F d θ : ℝ) : Prop :=
  W_F = F * d * Real.cos θ

end Phybook.work
