module

public import Mathlib
public import physics.electromagnetism.circuits.ohms_law.Formula
public import physics.electromagnetism.circuits.kirchhoff_voltage_law.Formula

@[expose] public section

namespace Phybook.led_light_resistor

/-- LED light: series resistor: `R = (V_s - V_led) / i`. `R`: series resistance needed (ohm); `V_s`:
battery voltage while the light is on (V); `V_led`: LED voltage at the chosen current (V); `i`:
chosen LED current (A). -/
def formula (R V_s V_led i : ℝ) : Prop :=
  R = (V_s - V_led) / i

/-- Everything the result needs. -/
def assumptions (R V_s V_led i V_R : ℝ) : Prop :=
  0 < i ∧ V_led < V_s ∧ Phybook.ohms_law.formula V_R i R ∧
    Phybook.kirchhoff_voltage_law.formula ![V_s, -V_R, -V_led]

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (R V_s V_led i V_R : ℝ),
    assumptions R V_s V_led i V_R → formula R V_s V_led i

end Phybook.led_light_resistor
