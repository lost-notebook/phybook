module

public import Mathlib

@[expose] public section

namespace Phybook.tyre_slip

/-- Tyre slip while braking: `s = (v - R_e * omega) / v`. `s`: braking slip ratio; `v`: vehicle
speed (m/s); `R_e`: tyre radius measured while rolling freely (m); `omega`: angular speed of the
wheel (rad/s). -/
def formula (s v R_e ω : ℝ) : Prop :=
  s = (v - R_e * ω) / v

end Phybook.tyre_slip
