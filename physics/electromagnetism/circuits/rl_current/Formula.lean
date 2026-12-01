module

public import Mathlib
public import physics.electromagnetism.circuits.ohms_law.Formula
public import physics.electromagnetism.induction.inductance.Formula
public import physics.electromagnetism.circuits.kirchhoff_voltage_law.Formula

@[expose] public section

namespace Phybook.rl_current

/-- RL circuit switching on: `i = (V_0 / R) * (1 - exp(-t * R / L))`. `i`: current at time t (A);
`V_0`: constant supply voltage (V); `R`: resistance (ohm); `t`: time since the supply was
connected (s); `L`: inductance (H). -/
def formula (i V_0 R t L : ℝ) : Prop :=
  i = V_0 / R * (1 - Real.exp (-t * R / L))

/-- Everything the result needs. -/
def assumptions (i V_0 R t L : ℝ) (cur di vr vl : ℝ → ℝ) : Prop :=
  0 < R ∧ 0 < L ∧ (∀ s, HasDerivAt cur (di s) s) ∧
    (∀ s, Phybook.ohms_law.formula (vr s) (cur s) R) ∧
    (∀ s, Phybook.inductance.formula (vl s) L (di s)) ∧
    (∀ s, Phybook.kirchhoff_voltage_law.formula ![V_0, -vr s, -vl s]) ∧ cur 0 = 0 ∧ i = cur t

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (i V_0 R t L : ℝ) (cur di vr vl : ℝ → ℝ),
    assumptions i V_0 R t L cur di vr vl → formula i V_0 R t L

end Phybook.rl_current
