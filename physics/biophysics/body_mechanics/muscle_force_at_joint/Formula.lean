module

public import Mathlib
public import physics.classical_mechanics.statics.torque_equilibrium.Formula

@[expose] public section

namespace Phybook.muscle_force_at_joint

/-- Muscle force at a joint: `F_m = (W_l * d_l + W_b * d_b) / d_m`. `F_m`: muscle force (N); `W_l`:
load being held (N); `d_l`: distance from the joint to the load's line of force, measured at
right angles (m); `W_b`: weight of the body part (N); `d_b`: distance from the joint to the body
part's line of weight, measured at right angles (m); `d_m`: distance from the joint to the
muscle's line of pull, measured at right angles (m). -/
def formula (F_m W_l d_l W_b d_b d_m : ℝ) : Prop :=
  F_m = (W_l * d_l + W_b * d_b) / d_m

/-- Everything the result needs. -/
def assumptions (F_m W_l d_l W_b d_b d_m : ℝ) : Prop :=
  0 < d_m ∧
    Phybook.torque_equilibrium.formula ![F_m * d_m, -(W_l * d_l), -(W_b * d_b)]

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (F_m W_l d_l W_b d_b d_m : ℝ),
    assumptions F_m W_l d_l W_b d_b d_m → formula F_m W_l d_l W_b d_b d_m

end Phybook.muscle_force_at_joint
