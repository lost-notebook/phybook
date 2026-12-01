module

public import physics.relativity.spacetime.relativistic_velocity_addition.Formula

public section

namespace Phybook.relativistic_velocity_addition

/-- Divide the transformed distance by the transformed time. -/
theorem proof : statement := by
  rintro u u_p v c_0 x t x_p t_p γ ⟨hc, hg, ht, hd, h1, h2, ⟨h3, h4⟩⟩
  have e1 : x = γ * t_p * (u_p + v) := by
    rw [h3, h1]
    ring
  have e2 : t = γ * t_p * (1 + u_p * v / c_0 ^ 2) := by
    rw [h4, h1]
    ring
  unfold formula
  rw [h2, e1, e2, mul_div_mul_left _ _ (mul_pos hg ht).ne']

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (u u_p v c_0 x t x_p t_p γ : ℝ), assumptions u u_p v c_0 x t x_p t_p γ := by
  exact ⟨0, 0, 0, 1, 0, 1, 0, 1, 1, by norm_num [assumptions,
    Phybook.lorentz_transformation.formula]⟩

end Phybook.relativistic_velocity_addition
