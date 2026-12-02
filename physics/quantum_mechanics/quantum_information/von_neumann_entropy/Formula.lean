module

public import Mathlib

@[expose] public section

namespace Phybook.von_neumann_entropy

/-- Von Neumann entropy: `S = -sum_i w_i * log(w_i)`. `S`: entropy (nats); `n`: number of
eigenvalues; `w i`: eigenvalue `i` of the density matrix. Eigenvalues of zero add nothing,
because `Real.log 0 = 0` in Lean. -/
def formula (S : ℝ) (n : ℕ) (w : Fin n → ℝ) : Prop :=
  S = -∑ i, w i * Real.log (w i)

end Phybook.von_neumann_entropy
