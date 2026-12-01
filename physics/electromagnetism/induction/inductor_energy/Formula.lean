module

public import Mathlib
public import physics.electromagnetism.induction.inductance.Formula

@[expose] public section

namespace Phybook.inductor_energy

/-- Energy stored in an inductor: `U = L * i**2 / 2`. `U`: stored energy (J); `L`: inductance (H);
`i`: current (A). -/
def formula (U L i : ℝ) : Prop :=
  U = L * i ^ 2 / 2

/-- Everything the result needs. -/
def assumptions (U L i : ℝ) (V : ℝ → ℝ → ℝ) : Prop :=
  0 < L ∧ 0 ≤ i ∧ (∀ di_dt j, Phybook.inductance.formula (V di_dt j) L di_dt) ∧
    U = ∫ j in (0 : ℝ)..i, V 1 j * j

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (U L i : ℝ) (V : ℝ → ℝ → ℝ),
    assumptions U L i V → formula U L i

end Phybook.inductor_energy
