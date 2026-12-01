module

public import physics.quantum_mechanics.entanglement.chsh_limit.Formula

public section

namespace Phybook.chsh_limit

/-- The limit holds for each hidden state, so it also holds for their average. -/
theorem proof : statement := by
  rintro S n w a₀ a₁ b₀ b₁ ⟨hw, hs, h1, h2, h3, h4, hS⟩
  have hp : ∀ j, |a₀ j * b₀ j + a₀ j * b₁ j + a₁ j * b₀ j - a₁ j * b₁ j| ≤ 2 := fun j => by
    have e : a₀ j * b₀ j + a₀ j * b₁ j + a₁ j * b₀ j - a₁ j * b₁ j =
        a₀ j * (b₀ j + b₁ j) + a₁ j * (b₀ j - b₁ j) := by ring
    have e1 : |a₀ j * (b₀ j + b₁ j)| ≤ |b₀ j + b₁ j| := by
      rw [abs_mul]
      exact mul_le_of_le_one_left (abs_nonneg _) (h1 j)
    have e2 : |a₁ j * (b₀ j - b₁ j)| ≤ |b₀ j - b₁ j| := by
      rw [abs_mul]
      exact mul_le_of_le_one_left (abs_nonneg _) (h2 j)
    have e3 : |b₀ j + b₁ j| + |b₀ j - b₁ j| ≤ 2 := by
      have f1 := abs_le.mp (h3 j)
      have f2 := abs_le.mp (h4 j)
      rcases abs_cases (b₀ j + b₁ j) with h | h <;>
        rcases abs_cases (b₀ j - b₁ j) with g | g <;> linarith [f1.1, f1.2, f2.1, f2.2]
    rw [e]
    linarith [abs_add_le (a₀ j * (b₀ j + b₁ j)) (a₁ j * (b₀ j - b₁ j))]
  unfold formula
  rw [hS]
  calc |∑ j, w j * (a₀ j * b₀ j + a₀ j * b₁ j + a₁ j * b₀ j - a₁ j * b₁ j)|
      ≤ ∑ j, |w j * (a₀ j * b₀ j + a₀ j * b₁ j + a₁ j * b₀ j - a₁ j * b₁ j)| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ j, w j * 2 := Finset.sum_le_sum fun j _ => by
        rw [abs_mul, abs_of_nonneg (hw j)]
        exact mul_le_mul_of_nonneg_left (hp j) (hw j)
    _ = 2 := by rw [← Finset.sum_mul, hs, one_mul]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (S : ℝ) (n : ℕ) (w a₀ a₁ b₀ b₁ : Fin n → ℝ), assumptions S n w a₀ a₁ b₀ b₁ := by
  refine ⟨2, 1, fun _ => 1, fun _ => 1, fun _ => 1, fun _ => 1, fun _ => 1, ?_⟩
  norm_num [assumptions]

end Phybook.chsh_limit
