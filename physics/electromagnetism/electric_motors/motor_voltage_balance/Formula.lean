module

public import Mathlib
public import physics.electromagnetism.circuits.ohms_law.Formula
public import physics.electromagnetism.circuits.kirchhoff_voltage_law.Formula

@[expose] public section

namespace Phybook.motor_voltage_balance

/-- DC motor voltage at steady current: `V = i * R + E_b`. `V`: voltage across the motor (V); `i`:
steady current through the windings (A); `R`: winding resistance (ohm); `E_b`: back-EMF (V). -/
def formula (V i R E_b : ℝ) : Prop :=
  V = i * R + E_b

/-- Everything the result needs. -/
def assumptions (V i R E_b V_R : ℝ) : Prop :=
  0 < R ∧ Phybook.ohms_law.formula V_R i R ∧
    Phybook.kirchhoff_voltage_law.formula ![V, -V_R, -E_b]

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (V i R E_b V_R : ℝ),
    assumptions V i R E_b V_R → formula V i R E_b

end Phybook.motor_voltage_balance
