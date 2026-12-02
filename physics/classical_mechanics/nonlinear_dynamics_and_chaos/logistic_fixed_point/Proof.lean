module

public import physics.classical_mechanics.nonlinear_dynamics_and_chaos.logistic_fixed_point.Formula

public section

namespace Phybook.logistic_fixed_point

/-- Divide the fixed-point equation by `x_s`, which isn't 0. -/
theorem proof : statement := by
  rintro x_s μ ⟨hm, hx, h⟩
  unfold Phybook.logistic_map.formula at h
  have h2 : x_s * (4 * μ * (1 - x_s) - 1) = 0 := by linear_combination -h
  rcases mul_eq_zero.mp h2 with h3 | h3
  · exact absurd h3 hx
  · unfold formula
    field_simp
    linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (x_s μ : ℝ), assumptions x_s μ := by
  exact ⟨1 / 2, 1 / 2, by norm_num [assumptions, Phybook.logistic_map.formula]⟩

end Phybook.logistic_fixed_point
