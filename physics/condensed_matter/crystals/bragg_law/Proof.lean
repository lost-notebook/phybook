module

public import physics.condensed_matter.crystals.bragg_law.Formula

public section

namespace Phybook.bragg_law

/-- The extra distance is a whole number of wavelengths. -/
theorem proof : statement := by
  rintro d θ m lam Δ ⟨_, _, h1, h2⟩
  unfold formula
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (d θ m lam Δ : ℝ), assumptions d θ m lam Δ := by
  exact ⟨1, 0, 0, 1, 0, by norm_num [assumptions]⟩

end Phybook.bragg_law
