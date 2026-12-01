module

public import physics.classical_mechanics.energy.work_energy_theorem.Formula

public section

namespace Phybook.work_energy_theorem

/-- Combine Newton's second law with the link between velocity and position. -/
theorem proof : statement := by
  rintro W_net K_f K_i F m a v_f v_i d ⟨_, h1, h2, h3, h4, h5⟩
  unfold Phybook.newton_second_law.formula at h1
  unfold Phybook.constant_acceleration_speed.formula at h2
  unfold Phybook.work.formula at h3
  unfold Phybook.kinetic_energy.formula at h4 h5
  unfold formula
  rw [h3, h4, h5, h1, Real.cos_zero]
  linear_combination -(m / 2) * h2

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (W_net K_f K_i F m a v_f v_i d : ℝ), assumptions W_net K_f K_i F m a v_f v_i d := by
  exact ⟨2, 2, 0, 2, 1, 2, 2, 0, 1, by norm_num [assumptions,
    Phybook.newton_second_law.formula, Phybook.constant_acceleration_speed.formula,
    Phybook.work.formula, Phybook.kinetic_energy.formula]⟩

end Phybook.work_energy_theorem
