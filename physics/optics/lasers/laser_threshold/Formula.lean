module

public import Mathlib

@[expose] public section

namespace Phybook.laser_threshold

/-- Laser gain needed to start: `g_th = a_l - log(R_1 * R_2) / (2 * L)`. `g_th`: gain needed for
each metre (1/m); `a_l`: loss for each metre inside the laser (1/m); `R_1`: fraction of power
reflected by mirror 1; `R_2`: fraction of power reflected by mirror 2; `L`: distance between the
mirrors (m). -/
def formula (g_th a_l R_1 R_2 L : ℝ) : Prop :=
  g_th = a_l - Real.log (R_1 * R_2) / (2 * L)

/-- Everything the result needs. -/
def assumptions (g_th a_l R_1 R_2 L : ℝ) : Prop :=
  0 < R_1 ∧ 0 < R_2 ∧ 0 < L ∧
    R_1 * R_2 * Real.exp (2 * (g_th - a_l) * L) = 1

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (g_th a_l R_1 R_2 L : ℝ),
    assumptions g_th a_l R_1 R_2 L → formula g_th a_l R_1 R_2 L

end Phybook.laser_threshold
