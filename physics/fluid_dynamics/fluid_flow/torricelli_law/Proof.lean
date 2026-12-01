module

public import physics.fluid_dynamics.fluid_flow.torricelli_law.Formula

public section

namespace Phybook.torricelli_law

/-- The pressures cancel in Bernoulli's equation, and the surface has almost no speed. -/
theorem proof : statement := by
  rintro v g h p ρ ⟨hρ, _, _, hv, h1⟩
  unfold Phybook.bernoulli_equation.formula at h1
  have h2 : 2 * g * h = v ^ 2 := by
    apply mul_left_cancel₀ hρ.ne'
    linear_combination 2 * h1
  unfold formula
  rw [h2, Real.sqrt_sq hv]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v g h p ρ : ℝ), assumptions v g h p ρ := by
  exact ⟨2, 2, 1, 0, 1, by norm_num [assumptions, Phybook.bernoulli_equation.formula]⟩

end Phybook.torricelli_law
