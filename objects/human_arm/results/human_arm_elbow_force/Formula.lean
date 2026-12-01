module

public import Mathlib
public import physics.biophysics.body_mechanics.muscle_force_at_joint.Formula
public import physics.classical_mechanics.statics.force_equilibrium.Formula

@[expose] public section

namespace Phybook.human_arm_elbow_force

/-- Human arm: downward force at the elbow: `R_e = (W_l * d_l + W_b * d_b) / d_m - W_l - W_b`.
`R_e`: downward push from the upper arm (N); `W_l`: load in the hand (N); `d_l`: distance from
the elbow to the load's line of force (m); `W_b`: weight of the forearm and hand (N); `d_b`:
distance from the elbow to that weight's line of force (m); `d_m`: distance from the elbow to
the muscle's line of force (m). -/
def formula (R_e W_l d_l W_b d_b d_m : ℝ) : Prop :=
  R_e = (W_l * d_l + W_b * d_b) / d_m - W_l - W_b

/-- Everything the result needs. -/
def assumptions (R_e W_l d_l W_b d_b d_m F_m : ℝ) : Prop :=
  0 < d_m ∧ Phybook.muscle_force_at_joint.formula F_m W_l d_l W_b d_b d_m ∧
    Phybook.force_equilibrium.formula ![F_m, -W_l, -W_b, -R_e]

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (R_e W_l d_l W_b d_b d_m F_m : ℝ),
    assumptions R_e W_l d_l W_b d_b d_m F_m → formula R_e W_l d_l W_b d_b d_m

end Phybook.human_arm_elbow_force
