module

public import Mathlib

@[expose] public section

namespace Phybook.shannon_entropy

/-- Shannon entropy: `H = sum_i p_i * log2(1 / p_i)`. `H`: average information from one outcome
(bits); `n`: number of possible outcomes; `p i`: chance of outcome `i`. Outcomes with zero
chance add nothing, because `Real.logb 2 0 = 0` in Lean. -/
def formula (H : ℝ) (n : ℕ) (p : Fin n → ℝ) : Prop :=
  H = ∑ i, p i * Real.logb 2 (1 / p i)

end Phybook.shannon_entropy
