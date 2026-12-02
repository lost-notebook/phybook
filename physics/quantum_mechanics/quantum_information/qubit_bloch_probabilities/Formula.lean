module

public import Mathlib
public import physics.quantum_mechanics.quantum_information.qubit_probabilities.Formula

@[expose] public section

namespace Phybook.qubit_bloch_probabilities

/-- Measurement chances from the Bloch sphere angle: `P_0 = cos(theta/2)**2; P_1 = sin(theta/2)**2`.
`P_0`: chance of measuring 0; `P_1`: chance of measuring 1; `theta`: angle from the top of the
Bloch sphere (rad). -/
def formula (P_0 P_1 θ : ℝ) : Prop :=
  P_0 = Real.cos (θ / 2) ^ 2 ∧ P_1 = Real.sin (θ / 2) ^ 2

/-- Everything the result needs. -/
def assumptions (P_0 P_1 θ a b : ℝ) : Prop :=
  a = Real.cos (θ / 2) ∧ b = Real.sin (θ / 2) ∧ Phybook.qubit_probabilities.formula P_0 P_1 a b

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (P_0 P_1 θ a b : ℝ),
    assumptions P_0 P_1 θ a b → formula P_0 P_1 θ

end Phybook.qubit_bloch_probabilities
