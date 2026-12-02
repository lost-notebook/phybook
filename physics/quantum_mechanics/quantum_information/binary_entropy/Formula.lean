module

public import Mathlib
public import physics.quantum_mechanics.quantum_information.shannon_entropy.Formula

@[expose] public section

namespace Phybook.binary_entropy

/-- Binary entropy: `H = p * log2(1 / p) + (1 - p) * log2(1 / (1 - p))`. `H`: average information
from one outcome (bits); `p`: chance of one outcome. In the assumptions, `q` lists the two
chances. -/
def formula (H p : ℝ) : Prop :=
  H = p * Real.logb 2 (1 / p) + (1 - p) * Real.logb 2 (1 / (1 - p))

/-- Everything the result needs. -/
def assumptions (H p : ℝ) (q : Fin 2 → ℝ) : Prop :=
  q 0 = p ∧ q 1 = 1 - p ∧ Phybook.shannon_entropy.formula H 2 q

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (H p : ℝ) (q : Fin 2 → ℝ),
    assumptions H p q → formula H p

end Phybook.binary_entropy
