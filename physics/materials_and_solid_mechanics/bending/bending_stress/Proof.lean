module

public import physics.materials_and_solid_mechanics.bending.bending_stress.Formula

public section

namespace Phybook.bending_stress

/-- The same curvature sets both the moment and the stress. -/
theorem proof : statement := by
  rintro σ M y I E ε R_b ⟨hE, hI, hR, h1, h2, h3⟩
  simp only [Phybook.bending_strain.formula, Phybook.youngs_modulus.formula] at *
  unfold formula
  rw [h3, h2, h1]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (σ M y I E ε R_b : ℝ), assumptions σ M y I E ε R_b := by
  exact ⟨1, 1, 1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.bending_strain.formula,
    Phybook.youngs_modulus.formula]⟩

end Phybook.bending_stress
