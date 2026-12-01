module

public import physics.optics.lenses_and_mirrors.mirror_equation.Formula

public section

namespace Phybook.mirror_equation

/-- Both pairs of similar triangles give the same image size. -/
theorem proof : statement := by
  rintro d_o d_i R h_o h_i ⟨hi, hR, hlt, _, h1, h2⟩
  have ho : 0 < d_o := hR.trans hlt
  have hd : d_o - R ≠ 0 := by linarith
  rw [h1, div_eq_div_iff ho.ne' hd] at h2
  unfold formula
  field_simp
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (d_o d_i R h_o h_i : ℝ), assumptions d_o d_i R h_o h_i := by
  exact ⟨3, 3 / 2, 2, 2, 1, by norm_num [assumptions]⟩

end Phybook.mirror_equation
