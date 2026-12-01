module

public import physics.materials_and_solid_mechanics.bending.bending_strain.Formula

public section

namespace Phybook.bending_strain

/-- Compare the length of each layer's arc. -/
theorem proof : statement := by
  rintro ε y R_b θ ΔL ⟨hR, _, hθ, h1, h2⟩
  simp only [Phybook.normal_strain.formula] at *
  unfold formula
  rw [h2, h1]
  field_simp
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (ε y R_b θ ΔL : ℝ), assumptions ε y R_b θ ΔL := by
  exact ⟨1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.normal_strain.formula]⟩

end Phybook.bending_strain
