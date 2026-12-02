module

public import physics.quantum_mechanics.quantum_information.qubit_bloch_probabilities.Formula

public section

namespace Phybook.qubit_bloch_probabilities

/-- On the Bloch sphere, the amplitudes are `cos(θ / 2)` and `sin(θ / 2)`. -/
theorem proof : statement := by
  rintro P_0 P_1 θ a b ⟨ha, hb, h0, h1⟩
  unfold formula
  rw [h0, h1, ha, hb]
  exact ⟨rfl, rfl⟩

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (P_0 P_1 θ a b : ℝ), assumptions P_0 P_1 θ a b := by
  exact ⟨1, 0, 0, 1, 0, by norm_num [assumptions, Phybook.qubit_probabilities.formula]⟩

end Phybook.qubit_bloch_probabilities
