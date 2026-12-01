module

public import physics.materials_and_solid_mechanics.bending.bending_stress.Formula

public section

namespace Phybook.bending_stress

/-- A straight beam has no moment or stress. In a bent beam, the same curvature sets both. -/
theorem proof : statement := by
  rintro σ M y I E ε R_b s ⟨hE, hI, h3, (⟨hM, he⟩ | ⟨hR, _, _, h1, h2⟩)⟩
  · simp only [Phybook.youngs_modulus.formula] at h3
    unfold formula
    rw [h3, hM, he]
    simp
  · simp only [Phybook.bending_strain.formula, Phybook.youngs_modulus.formula] at *
    unfold formula
    rw [h3, h2, h1]
    field_simp

/-- An example with a negative moment that meets every assumption, so they don't contradict each
other. -/
theorem assumptions_possible : ∃ (σ M y I E ε R_b s : ℝ), assumptions σ M y I E ε R_b s := by
  exact ⟨-1 / 2, -1, 1 / 2, 1, 1, -1 / 2, 1, -1, by norm_num [assumptions,
    Phybook.bending_strain.formula,
    Phybook.youngs_modulus.formula]⟩

end Phybook.bending_stress
