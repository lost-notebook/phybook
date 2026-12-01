module

public import objects.paper_clip.results.paper_clip_surface_strain.Formula

public section

namespace Phybook.paper_clip_surface_strain

/-- The outside of the wire is one radius from its centre. -/
theorem proof : statement := by
  rintro ε d_w R_b ⟨_, hR, _, h⟩
  simp only [Phybook.bending_strain.formula] at *
  unfold formula
  rw [h]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (ε d_w R_b : ℝ), assumptions ε d_w R_b := by
  exact ⟨1 / 2, 1, 1, by norm_num [assumptions,
    Phybook.bending_strain.formula]⟩

end Phybook.paper_clip_surface_strain
