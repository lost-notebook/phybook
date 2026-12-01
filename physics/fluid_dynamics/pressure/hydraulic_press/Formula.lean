module

public import Mathlib
public import physics.fluid_dynamics.pressure.fluid_pressure.Formula
public import physics.fluid_dynamics.pressure.pascals_principle.Formula

@[expose] public section

namespace Phybook.hydraulic_press

/-- Hydraulic press: `F_2 = F_1 * A_2 / A_1`. `F_2`: extra force on piston 2 (N); `F_1`: extra force
on piston 1 (N); `A_2`: area of piston 2 (m^2); `A_1`: area of piston 1 (m^2). -/
def formula (F_2 F_1 A_2 A_1 : ℝ) : Prop :=
  F_2 = F_1 * A_2 / A_1

/-- Everything the result needs. -/
def assumptions (F_2 F_1 A_2 A_1 Δp_1 Δp_2 : ℝ) : Prop :=
  0 < A_1 ∧ 0 < A_2 ∧ Phybook.fluid_pressure.formula Δp_1 F_1 A_1 ∧
    Phybook.fluid_pressure.formula Δp_2 F_2 A_2 ∧ Phybook.pascals_principle.formula Δp_1 Δp_2

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (F_2 F_1 A_2 A_1 Δp_1 Δp_2 : ℝ),
    assumptions F_2 F_1 A_2 A_1 Δp_1 Δp_2 → formula F_2 F_1 A_2 A_1

end Phybook.hydraulic_press
