module

public import Mathlib
public import physics.classical_mechanics.statics.torque_equilibrium.Formula

@[expose] public section

namespace Phybook.lever

/-- Ideal lever: `F_e * d_e = F_l * d_l`. `F_e`: force you apply (N); `d_e`: distance from the pivot
to the line of your force, measured at right angles (m); `F_l`: load (N); `d_l`: distance from
the pivot to the line of the load, measured at right angles (m). -/
def formula (F_e d_e F_l d_l : ℝ) : Prop :=
  F_e * d_e = F_l * d_l

/-- Everything the result needs. -/
def assumptions (F_e d_e F_l d_l : ℝ) : Prop :=
  0 < d_e ∧ 0 < d_l ∧ Phybook.torque_equilibrium.formula ![F_e * d_e, -(F_l * d_l)]

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (F_e d_e F_l d_l : ℝ),
    assumptions F_e d_e F_l d_l → formula F_e d_e F_l d_l

end Phybook.lever
