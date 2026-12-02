module

public import physics.quantum_mechanics.quantum_information.binary_entropy.Formula

public section

namespace Phybook.binary_entropy

/-- Write out Shannon's sum for two outcomes. -/
theorem proof : statement := by
  rintro H p q ⟨h0, h1, h⟩
  unfold Phybook.shannon_entropy.formula at h
  rw [Fin.sum_univ_two, h0, h1] at h
  exact h

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (H p : ℝ) (q : Fin 2 → ℝ), assumptions H p q := by
  refine ⟨1, 1 / 2, ![1 / 2, 1 / 2], by simp, by norm_num, ?_⟩
  unfold Phybook.shannon_entropy.formula
  rw [Fin.sum_univ_two]
  norm_num

end Phybook.binary_entropy
