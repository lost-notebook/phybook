module

public import physics.classical_mechanics.friction.sliding_angle.Formula

public section

namespace Phybook.sliding_angle

/-- Just before sliding, the largest static friction balances the part of the weight down the slope. -/
theorem proof : statement := by
  rintro θ μ_s W W_par W_perp N f m a ⟨hW, _, ha, hc, ⟨h1, _⟩, h2, h3, h4⟩
  unfold Phybook.slope_normal_force.formula at h2
  unfold Phybook.static_friction_limit.formula at h3
  unfold Phybook.newton_second_law.formula at h4
  unfold formula
  rw [Real.tan_eq_sin_div_cos, div_eq_iff hc.ne']
  rw [ha, h1, h3, h2] at h4
  have h : W * (Real.sin θ - μ_s * Real.cos θ) = 0 := by linear_combination h4
  rcases mul_eq_zero.mp h with h | h
  · exact absurd h hW.ne'
  · linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (θ μ_s W W_par W_perp N f m a : ℝ), assumptions θ μ_s W W_par W_perp N f m a := by
  exact ⟨0, 0, 1, 0, 1, 1, 0, 1, 0, by norm_num [assumptions, Phybook.weight_on_slope.formula,
    Phybook.slope_normal_force.formula, Phybook.static_friction_limit.formula,
    Phybook.newton_second_law.formula]⟩

end Phybook.sliding_angle
