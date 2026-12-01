module

public import Mathlib

@[expose] public section

namespace Phybook.lensmaker_equation

/-- Lensmaker's equation: `1 / f = (n - 1) * (1 / R_1 - 1 / R_2)`. `f`: focal length (m); `n`: lens
index divided by the surrounding material's index; `R_1`: radius of the first surface, positive
if its centre is on the far side (m); `R_2`: radius of the second surface, using the same sign
rule (m). -/
def formula (f n R_1 R_2 : ℝ) : Prop :=
  1 / f = (n - 1) * (1 / R_1 - 1 / R_2)

/-- Everything the result needs. -/
def assumptions (f n R_1 R_2 s : ℝ) : Prop :=
  f ≠ 0 ∧ R_1 ≠ 0 ∧ R_2 ≠ 0 ∧ s ≠ 0 ∧ n / s = (n - 1) / R_1 ∧
    1 / f - n / s = (1 - n) / R_2

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (f n R_1 R_2 s : ℝ),
    assumptions f n R_1 R_2 s → formula f n R_1 R_2

end Phybook.lensmaker_equation
