module

public import objects.box_on_ramp.results.box_on_ramp_sliding_acceleration.Formula

public section

namespace Phybook.box_on_ramp_sliding_acceleration

/-- Add up the forces along the ramp, then divide by the mass. -/
theorem proof : statement := by
  rintro a g θ μ_k m W W_par W_perp N f ⟨hm, _, h1, ⟨h2, _⟩, h3, h4, h5⟩
  unfold Phybook.weight.formula at h1
  unfold Phybook.slope_normal_force.formula at h3
  unfold Phybook.kinetic_friction.formula at h4
  unfold Phybook.newton_second_law.formula at h5
  unfold formula
  rw [h2, h4, h3, h1] at h5
  apply mul_left_cancel₀ hm.ne'
  linear_combination -h5

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (a g θ μ_k m W W_par W_perp N f : ℝ), assumptions a g θ μ_k m W W_par W_perp N f := by
  exact ⟨0, 1, 0, 0, 1, 1, 0, 1, 1, 0, by norm_num [assumptions, Phybook.weight.formula,
    Phybook.weight_on_slope.formula, Phybook.slope_normal_force.formula,
    Phybook.kinetic_friction.formula, Phybook.newton_second_law.formula]⟩

end Phybook.box_on_ramp_sliding_acceleration
