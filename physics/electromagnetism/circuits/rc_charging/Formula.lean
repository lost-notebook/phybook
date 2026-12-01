module

public import Mathlib
public import physics.electromagnetism.circuits.ohms_law.Formula
public import physics.electromagnetism.circuits.kirchhoff_voltage_law.Formula

@[expose] public section

namespace Phybook.rc_charging

/-- RC circuit charging: `v = V_0 * (1 - exp(-t / (R * C)))`. `v`: capacitor voltage at time t (V);
`V_0`: constant supply voltage (V); `t`: time since the supply was connected (s); `R`:
resistance (ohm); `C`: capacitance (F). -/
def formula (v V_0 t R C : ℝ) : Prop :=
  v = V_0 * (1 - Real.exp (-t / (R * C)))

/-- Everything the result needs. -/
def assumptions (v V_0 t R C : ℝ) (vc dv i vr : ℝ → ℝ) : Prop :=
  0 < R ∧ 0 < C ∧ (∀ s, HasDerivAt vc (dv s) s) ∧ (∀ s, i s = C * dv s) ∧
    (∀ s, Phybook.ohms_law.formula (vr s) (i s) R) ∧
    (∀ s, Phybook.kirchhoff_voltage_law.formula ![V_0, -vr s, -vc s]) ∧ vc 0 = 0 ∧ v = vc t

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v V_0 t R C : ℝ) (vc dv i vr : ℝ → ℝ),
    assumptions v V_0 t R C vc dv i vr → formula v V_0 t R C

end Phybook.rc_charging
