module

public import Mathlib
public import physics.electromagnetism.electrostatics.electric_field.Formula
public import physics.electromagnetism.magnetism.magnetic_force_on_charge.Formula
public import physics.electromagnetism.electrostatics.uniform_field_voltage.Formula

@[expose] public section

namespace Phybook.hall_voltage

/-- Hall voltage: `V_H = i * B / (n * q * t)`. `V_H`: size of the Hall voltage (V); `i`: current
(A); `B`: magnetic field at right angles to the strip (T); `n`: moving charges in each cubic
metre (1/m^3); `q`: size of each charge (C); `t`: strip thickness, along the magnetic field (m). -/
def formula (V_H i B n q t : ℝ) : Prop :=
  V_H = i * B / (n * q * t)

/-- Everything the result needs. -/
def assumptions (V_H i B n q t w v E F_e F_m : ℝ) : Prop :=
  0 < n ∧ 0 < q ∧ 0 < t ∧ 0 < w ∧ i = n * q * v * (w * t) ∧
    Phybook.electric_field.formula E F_e q ∧
    Phybook.magnetic_force_on_charge.formula F_m q v B (Real.pi / 2) ∧ F_e = F_m ∧
    Phybook.uniform_field_voltage.formula V_H E w

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (V_H i B n q t w v E F_e F_m : ℝ),
    assumptions V_H i B n q t w v E F_e F_m → formula V_H i B n q t

end Phybook.hall_voltage
