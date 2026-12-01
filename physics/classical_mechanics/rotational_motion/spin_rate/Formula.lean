module

public import Mathlib

@[expose] public section

namespace Phybook.spin_rate

/-- Angular speed from turns per second: `omega = 2 * pi * n`. `omega`: angular speed (rad/s); `n`:
spin speed, in turns per second (rev/s). -/
def formula (ω n : ℝ) : Prop :=
  ω = 2 * Real.pi * n

end Phybook.spin_rate
