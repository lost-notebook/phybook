module

public import Mathlib
public import physics.nuclear_physics.radioactivity.radioactive_activity.Formula
public import physics.nuclear_physics.radioactivity.radioactive_decay.Formula

@[expose] public section

namespace Phybook.smoke_detector_activity

/-- Smoke detector: source activity over time: `A_c = A_0 * exp(-lam * t)`. `A_c`: activity at time
t (Bq); `A_0`: starting activity (Bq); `lam`: decay constant (1/s); `t`: time (s). -/
def formula (A_c A_0 lam t : ℝ) : Prop :=
  A_c = A_0 * Real.exp (-lam * t)

/-- Everything the result needs. -/
def assumptions (A_c A_0 lam t N N_0 : ℝ) : Prop :=
  0 < lam ∧ Phybook.radioactive_activity.formula A_0 lam N_0 ∧
    Phybook.radioactive_activity.formula A_c lam N ∧ Phybook.radioactive_decay.formula N N_0 lam t

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (A_c A_0 lam t N N_0 : ℝ),
    assumptions A_c A_0 lam t N N_0 → formula A_c A_0 lam t

end Phybook.smoke_detector_activity
