module

public import Mathlib

@[expose] public section

namespace Phybook.weight

/-- Weight: `W = m * g`. `W`: size of the weight (N); `m`: mass (kg); `g`: strength of gravity where
the object is (m/s^2). -/
def formula (W m g : ℝ) : Prop :=
  W = m * g

end Phybook.weight
