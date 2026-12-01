module

public import Mathlib

@[expose] public section

namespace Phybook.rolling_without_slipping

/-- Rolling without slipping: `v = R * omega`. `v`: speed of the wheel's centre (m/s); `R`: wheel
radius (m); `omega`: angular speed (rad/s). -/
def formula (v R ω : ℝ) : Prop :=
  v = R * ω

end Phybook.rolling_without_slipping
