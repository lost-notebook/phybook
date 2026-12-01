module

public import physics.classical_mechanics.statics.force_equilibrium.Formula

public section

namespace Phybook.force_equilibrium

/-- With no acceleration, Newton's second law gives zero net force. -/
theorem proof : statement := by
  rintro n F m a ⟨_, ha, h⟩
  simp only [Phybook.newton_second_law.formula] at *
  unfold formula
  rw [h, ha, mul_zero]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (n : ℕ) (F : Fin n → ℝ) (m a : ℝ), assumptions n F m a := by
  exact ⟨0, fun _ => 0, 1, 0, by norm_num [assumptions, Phybook.newton_second_law.formula]⟩

end Phybook.force_equilibrium
