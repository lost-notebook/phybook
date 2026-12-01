module

public import objects.camera.results.camera_image_distance.Formula

public section

namespace Phybook.camera_image_distance

/-- Rearrange the thin lens equation. -/
theorem proof : statement := by
  rintro d_i f d_o ⟨hf, hlt, hi, h1⟩
  simp only [Phybook.thin_lens_equation.formula] at *
  have ho : 0 < d_o := hf.trans hlt
  have hd : d_o - f ≠ 0 := by linarith
  unfold formula
  rw [eq_div_iff hd]
  field_simp at h1
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (d_i f d_o : ℝ), assumptions d_i f d_o := by
  exact ⟨2, 1, 2, by norm_num [assumptions,
    Phybook.thin_lens_equation.formula]⟩

end Phybook.camera_image_distance
