module

public import Mathlib
public import physics.electromagnetism.electrostatics.electric_field.Formula
public import physics.electromagnetism.magnetism.magnetic_force_on_charge.Formula

@[expose] public section

namespace Phybook.exb_drift_speed

/-- Drift across electric and magnetic fields: `v_E = E / B`. `v_E`: size of the average drift speed
(m/s); `E`: size of the electric field (V/m); `B`: size of the magnetic field (T). -/
def formula (v_E E B : ℝ) : Prop :=
  v_E = E / B

/-- Everything the result needs. -/
def assumptions (v_E E B q F_e F_m : ℝ) : Prop :=
  0 < q ∧ 0 < B ∧ Phybook.electric_field.formula E F_e q ∧
    Phybook.magnetic_force_on_charge.formula F_m q v_E B (Real.pi / 2) ∧ F_e = F_m

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v_E E B q F_e F_m : ℝ),
    assumptions v_E E B q F_e F_m → formula v_E E B

end Phybook.exb_drift_speed
