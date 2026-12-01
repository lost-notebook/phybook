module

public import physics.statistical_mechanics.phase_transitions.phase_boundary_slope.Formula

public section

namespace Phybook.phase_boundary_slope

/-- Both states have the same Gibbs energy change along the boundary. -/
theorem proof : statement := by
  rintro dp_dT L_m T ΔV S₁ S₂ V₁ V₂ ⟨hT, hV, h1, h2, h3⟩
  unfold formula
  rw [eq_div_iff (mul_ne_zero hT.ne' hV), h1, h2]
  linear_combination -T * h3

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (dp_dT L_m T ΔV S₁ S₂ V₁ V₂ : ℝ), assumptions dp_dT L_m T ΔV S₁ S₂ V₁ V₂ := by
  exact ⟨1, 1, 1, 1, 0, 1, 0, 1, by norm_num [assumptions]⟩

end Phybook.phase_boundary_slope
