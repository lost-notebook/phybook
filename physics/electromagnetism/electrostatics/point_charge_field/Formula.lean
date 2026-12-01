module

public import Mathlib
public import physics.electromagnetism.electrostatics.coulombs_law.Formula
public import physics.electromagnetism.electrostatics.electric_field.Formula

@[expose] public section

namespace Phybook.point_charge_field

/-- Electric field of a point charge: `E = k * Q / r**2`. `E`: electric field, positive when it
points away from the charge (N/C); `k`: Coulomb constant (N*m^2/C^2); `Q`: charge that makes the
field (C); `r`: distance from the charge (m). -/
def formula (E k Q r : ℝ) : Prop :=
  E = k * Q / r ^ 2

/-- Everything the result needs. -/
def assumptions (E k Q r F q : ℝ) : Prop :=
  q ≠ 0 ∧ 0 < r ∧ Phybook.coulombs_law.formula F k Q q r ∧ Phybook.electric_field.formula E F q

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (E k Q r F q : ℝ),
    assumptions E k Q r F q → formula E k Q r

end Phybook.point_charge_field
