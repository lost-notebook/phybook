module

public import physics.optics.optical_interference.double_slit_maxima.Formula

public section

namespace Phybook.double_slit_maxima

/-- The extra distance is a whole number of wavelengths. -/
theorem proof : statement := by
  rintro d θ m lam Δ ⟨h1, h2⟩
  unfold formula
  rw [← h1, h2]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (d θ m lam Δ : ℝ), assumptions d θ m lam Δ := by
  exact ⟨1, 0, 0, 1, 0, by norm_num [assumptions]⟩

end Phybook.double_slit_maxima
