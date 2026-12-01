module

public import Mathlib
public import physics.electromagnetism.circuits.series_resistors.Formula
public import physics.electromagnetism.circuits.ohms_law.Formula

@[expose] public section

namespace Phybook.voltage_divider

/-- Voltage divider: `V_out = V_in * R_2 / (R_1 + R_2)`. `V_out`: voltage across resistor 2 (V);
`V_in`: voltage across both resistors (V); `R_1`: resistance of resistor 1 (ohm); `R_2`:
resistance of resistor 2 (ohm). -/
def formula (V_out V_in R_1 R_2 : ℝ) : Prop :=
  V_out = V_in * R_2 / (R_1 + R_2)

/-- Everything the result needs. -/
def assumptions (V_out V_in R_1 R_2 R_eq i : ℝ) : Prop :=
  0 < R_1 ∧ 0 < R_2 ∧ Phybook.series_resistors.formula R_eq R_1 R_2 ∧
    Phybook.ohms_law.formula V_in i R_eq ∧ Phybook.ohms_law.formula V_out i R_2

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (V_out V_in R_1 R_2 R_eq i : ℝ),
    assumptions V_out V_in R_1 R_2 R_eq i → formula V_out V_in R_1 R_2

end Phybook.voltage_divider
