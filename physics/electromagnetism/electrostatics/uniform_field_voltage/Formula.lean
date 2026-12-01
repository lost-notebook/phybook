module

public import Mathlib
public import physics.electromagnetism.electrostatics.electric_field.Formula
public import physics.classical_mechanics.energy.work.Formula
public import physics.electromagnetism.electrostatics.voltage.Formula

@[expose] public section

namespace Phybook.uniform_field_voltage

/-- Voltage in a uniform electric field: `V_ab = E * d`. `V_ab`: voltage from a to b (V); `E`:
uniform electric field pointing from a to b (N/C); `d`: distance from a to b along the field
(m). -/
def formula (V_ab E d : ℝ) : Prop :=
  V_ab = E * d

/-- Everything the result needs. -/
def assumptions (V_ab E d F q W_ab : ℝ) : Prop :=
  0 < q ∧ 0 ≤ E ∧ 0 ≤ d ∧ Phybook.electric_field.formula E F q ∧
    Phybook.work.formula W_ab F d 0 ∧ Phybook.voltage.formula V_ab W_ab q

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (V_ab E d F q W_ab : ℝ),
    assumptions V_ab E d F q W_ab → formula V_ab E d

end Phybook.uniform_field_voltage
