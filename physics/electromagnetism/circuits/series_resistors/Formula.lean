module

public import Mathlib
public import physics.electromagnetism.circuits.kirchhoff_voltage_law.Formula
public import physics.electromagnetism.circuits.ohms_law.Formula

@[expose] public section

namespace Phybook.series_resistors

/-- Resistors in series: `R_eq = R_1 + R_2`. `R_eq`: total resistance (ohm); `R_1`: resistance of
resistor 1 (ohm); `R_2`: resistance of resistor 2 (ohm). -/
def formula (R_eq R_1 R_2 : ℝ) : Prop :=
  R_eq = R_1 + R_2

/-- Everything the result needs. -/
def assumptions (R_eq R_1 R_2 V V_1 V_2 i : ℝ) : Prop :=
  0 < i ∧ Phybook.kirchhoff_voltage_law.formula ![V, -V_1, -V_2] ∧
    Phybook.ohms_law.formula V_1 i R_1 ∧ Phybook.ohms_law.formula V_2 i R_2 ∧
    Phybook.ohms_law.formula V i R_eq

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (R_eq R_1 R_2 V V_1 V_2 i : ℝ),
    assumptions R_eq R_1 R_2 V V_1 V_2 i → formula R_eq R_1 R_2

end Phybook.series_resistors
