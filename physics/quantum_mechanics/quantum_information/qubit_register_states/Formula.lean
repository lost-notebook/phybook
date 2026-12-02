module

public import Mathlib

@[expose] public section

namespace Phybook.qubit_register_states

/-- Number of basis states of `n` qubits: `N_s = 2**n`. `N_s`: number of basis states; `n`: number
of qubits. In the assumptions, `d k` is the size of the state space of `k` qubits, which starts
at 1 and doubles with each qubit added, because the tensor product multiplies sizes. -/
def formula (N_s : ℝ) (n : ℕ) : Prop :=
  N_s = 2 ^ n

/-- Everything the result needs. -/
def assumptions (N_s : ℝ) (n : ℕ) (d : ℕ → ℝ) : Prop :=
  d 0 = 1 ∧ (∀ k, d (k + 1) = d k * 2) ∧ N_s = d n

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (N_s : ℝ) (n : ℕ) (d : ℕ → ℝ),
    assumptions N_s n d → formula N_s n

end Phybook.qubit_register_states
