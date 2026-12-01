module

public import physics.optics.diffraction.single_slit_minima.Formula

public section

namespace Phybook.single_slit_minima

/-- Light from neighbouring strips cancels out. -/
theorem proof : statement := by
  rintro a θ m lam ⟨hm, h⟩
  unfold formula
  field_simp at h
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (a θ m lam : ℝ), assumptions a θ m lam := by
  exact ⟨2, Real.pi / 2, 1, 2, by norm_num [assumptions]⟩

end Phybook.single_slit_minima
