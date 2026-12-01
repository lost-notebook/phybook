module

public import Mathlib
public import physics.electromagnetism.circuits.ohms_law.Formula
public import physics.electromagnetism.circuits.electrical_power.Formula

@[expose] public section

namespace Phybook.resistive_heating

/-- Resistive heating: `P = i**2 * R`. `P`: heating power in the resistance (W); `i`: current
through the resistance (A); `R`: resistance (ohm). -/
def formula (P i R : ℝ) : Prop :=
  P = i ^ 2 * R

/-- Everything the result needs. -/
def assumptions (P i R V : ℝ) : Prop :=
  0 < R ∧ Phybook.ohms_law.formula V i R ∧ Phybook.electrical_power.formula P V i

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (P i R V : ℝ),
    assumptions P i R V → formula P i R

end Phybook.resistive_heating
