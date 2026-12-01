module

public import physics.classical_mechanics.statics.torque_equilibrium.Formula

public section

namespace Phybook.torque_equilibrium

/-- With no angular acceleration, the net torque is zero. -/
theorem proof : statement := by
  rintro n τ I α ⟨_, ha, h⟩
  simp only [Phybook.rotational_second_law.formula] at *
  unfold formula
  rw [h, ha, mul_zero]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (n : ℕ) (τ : Fin n → ℝ) (I α : ℝ), assumptions n τ I α := by
  exact ⟨0, fun _ => 0, 1, 0, by norm_num [assumptions, Phybook.rotational_second_law.formula]⟩

end Phybook.torque_equilibrium
