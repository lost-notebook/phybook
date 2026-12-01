module

public import physics.materials_and_solid_mechanics.elasticity.rod_extension.Formula

public section

namespace Phybook.rod_extension

/-- Combine stress, strain and Young's modulus. -/
theorem proof : statement := by
  rintro ΔL F L_0 A E σ ε ⟨hL, hA, hE, h1, h2, h3⟩
  simp only [Phybook.normal_stress.formula, Phybook.normal_strain.formula, Phybook.youngs_modulus.formula] at *
  rw [h1, h2] at h3
  unfold formula
  rw [eq_div_iff (by positivity)]
  field_simp at h3
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (ΔL F L_0 A E σ ε : ℝ), assumptions ΔL F L_0 A E σ ε := by
  exact ⟨1, 1, 1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.normal_stress.formula,
    Phybook.normal_strain.formula,
    Phybook.youngs_modulus.formula]⟩

end Phybook.rod_extension
