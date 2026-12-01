module

public import physics.electromagnetism.induction.faraday_coil.Formula

public section

namespace Phybook.faraday_coil

/-- Each turn adds the same voltage, given by Maxwell's equations. -/
theorem proof : statement := by
  rintro emf N dΦ Φ_Es Q ε_0 Φ_Bs circ_E circ_B μ_0 I dΦ_E ⟨_, h1, _, _, h2, _⟩
  unfold formula
  rw [h1, h2]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (emf N dΦ Φ_Es Q ε_0 Φ_Bs circ_E circ_B μ_0 I dΦ_E : ℝ), assumptions emf N dΦ Φ_Es Q ε_0 Φ_Bs circ_E circ_B μ_0 I dΦ_E := by
  exact ⟨-1, 1, 1, 0, 0, 1, 0, -1, 0, 1, 0, 0, by norm_num [assumptions,
    Phybook.maxwell_equations.formula]⟩

end Phybook.faraday_coil
