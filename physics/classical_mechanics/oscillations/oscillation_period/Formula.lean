module

public import Mathlib

@[expose] public section

namespace Phybook.oscillation_period

/-- Period and angular frequency: `T = 2 * pi / omega`. `T`: time for one full cycle (s); `omega`:
angular frequency (rad/s). -/
def formula (T ω : ℝ) : Prop :=
  T = 2 * Real.pi / ω

end Phybook.oscillation_period
