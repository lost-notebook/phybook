module

public import physics.condensed_matter.soft_matter.stokes_einstein_diffusion.Formula

public section

namespace Phybook.stokes_einstein_diffusion

/-- The sphere's mobility is its drift speed divided by the Stokes drag. -/
theorem proof : statement := by
  rintro D k_B T η r μ_m F_s v ⟨hη, hr, hv, h1, h2, h3⟩
  unfold Phybook.einstein_relation.formula at h1
  unfold Phybook.stokes_law.formula at h2
  unfold formula
  rw [h1, h3, h2]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (D k_B T η r μ_m F_s v : ℝ), assumptions D k_B T η r μ_m F_s v := by
  refine ⟨1 / (6 * Real.pi), 1, 1, 1, 1, 1 / (6 * Real.pi), 6 * Real.pi, 1, by norm_num, by norm_num, by norm_num, ?_, ?_, ?_⟩
  · unfold Phybook.einstein_relation.formula; ring
  · unfold Phybook.stokes_law.formula; ring
  · ring

end Phybook.stokes_einstein_diffusion
