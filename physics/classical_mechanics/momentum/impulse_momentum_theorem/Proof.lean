module

public import physics.classical_mechanics.momentum.impulse_momentum_theorem.Formula

public section

namespace Phybook.impulse_momentum_theorem

/-- Force times time is mass times the change in velocity. -/
theorem proof : statement := by
  rintro J p_f p_i F m a v_f v_i Δv Δt ⟨_, ht, hv, h1, h2, h3, h4, h5⟩
  unfold Phybook.newton_second_law.formula at h1
  unfold Phybook.average_acceleration.formula at h2
  unfold Phybook.impulse.formula at h3
  unfold Phybook.linear_momentum.formula at h4 h5
  unfold formula
  rw [h3, h1, h2, h4, h5, hv]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (J p_f p_i F m a v_f v_i Δv Δt : ℝ), assumptions J p_f p_i F m a v_f v_i Δv Δt := by
  exact ⟨1, 1, 0, 1, 1, 1, 1, 0, 1, 1, by norm_num [assumptions,
    Phybook.newton_second_law.formula, Phybook.average_acceleration.formula,
    Phybook.impulse.formula, Phybook.linear_momentum.formula]⟩

end Phybook.impulse_momentum_theorem
