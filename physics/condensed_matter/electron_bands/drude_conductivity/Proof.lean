module

public import physics.condensed_matter.electron_bands.drude_conductivity.Formula

public section

namespace Phybook.drude_conductivity

/-- The same field sets the drift speed and current. -/
theorem proof : statement := by
  rintro σ n e τ m_e v E J ⟨hE, hm, h1, h2, h3⟩
  unfold formula
  apply mul_right_cancel₀ hE.ne'
  rw [← h3, h2, h1]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (σ n e τ m_e v E J : ℝ), assumptions σ n e τ m_e v E J := by
  exact ⟨1, 1, 1, 1, 1, 1, 1, 1, by norm_num [assumptions]⟩

end Phybook.drude_conductivity
