module

public import Mathlib
public import physics.electromagnetism.circuits.voltage_divider.Formula

@[expose] public section

namespace Phybook.op_amp_gain

/-- Non-inverting op-amp: `V_out = V_in * (R_1 + R_2) / R_2`. `V_out`: output voltage (V); `V_in`:
input voltage (V); `R_1`: resistor from the output to the inverting input (ohm); `R_2`: resistor
from the inverting input to ground (ohm). -/
def formula (V_out V_in R_1 R_2 : ℝ) : Prop :=
  V_out = V_in * (R_1 + R_2) / R_2

/-- Everything the result needs. -/
def assumptions (V_out V_in R_1 R_2 V_m : ℝ) : Prop :=
  0 < R_1 ∧ 0 < R_2 ∧ V_m = V_in ∧ Phybook.voltage_divider.formula V_m V_out R_1 R_2

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (V_out V_in R_1 R_2 V_m : ℝ),
    assumptions V_out V_in R_1 R_2 V_m → formula V_out V_in R_1 R_2

end Phybook.op_amp_gain
