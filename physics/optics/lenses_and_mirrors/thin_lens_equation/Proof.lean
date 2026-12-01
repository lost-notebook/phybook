module

public import physics.optics.lenses_and_mirrors.thin_lens_equation.Formula

public section

namespace Phybook.thin_lens_equation

/-- Both pairs of similar triangles give the same image size. -/
theorem proof : statement := by
  rintro f d_o d_i h_o h_i ⟨hf, ho, hi, _, h1, h2⟩
  rw [h1] at h2
  unfold formula
  field_simp at h2 ⊢
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (f d_o d_i h_o h_i : ℝ), assumptions f d_o d_i h_o h_i := by
  exact ⟨1, 2, 2, 1, 1, by norm_num [assumptions]⟩

end Phybook.thin_lens_equation
