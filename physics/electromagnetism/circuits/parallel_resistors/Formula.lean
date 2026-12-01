module

public import Mathlib
public import physics.electromagnetism.circuits.kirchhoff_current_law.Formula
public import physics.electromagnetism.circuits.ohms_law.Formula

@[expose] public section

namespace Phybook.parallel_resistors

/-- Resistors in parallel: `1 / R_eq = 1 / R_1 + 1 / R_2`. `R_eq`: total resistance (ohm); `R_1`:
resistance of resistor 1 (ohm); `R_2`: resistance of resistor 2 (ohm). -/
def formula (R_eq R_1 R_2 : ℝ) : Prop :=
  1 / R_eq = 1 / R_1 + 1 / R_2

/-- Everything the result needs. -/
def assumptions (R_eq R_1 R_2 V i i_1 i_2 : ℝ) : Prop :=
  0 < R_1 ∧ 0 < R_2 ∧ 0 < R_eq ∧ 0 < V ∧
    Phybook.kirchhoff_current_law.formula ![i, -i_1, -i_2] ∧
    Phybook.ohms_law.formula V i_1 R_1 ∧ Phybook.ohms_law.formula V i_2 R_2 ∧
    Phybook.ohms_law.formula V i R_eq

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (R_eq R_1 R_2 V i i_1 i_2 : ℝ),
    assumptions R_eq R_1 R_2 V i i_1 i_2 → formula R_eq R_1 R_2

end Phybook.parallel_resistors
