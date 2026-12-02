module

public import physics.condensed_matter.nanoscale_physics.sphere_surface_to_volume.Formula

public section

namespace Phybook.sphere_surface_to_volume

/-- Divide the area of a sphere by its volume. -/
theorem proof : statement := by
  rintro a_v r S_A V ⟨hr, h1, h2, h3⟩
  unfold formula
  rw [h3, h1, h2]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (a_v r S_A V : ℝ), assumptions a_v r S_A V := by
  exact ⟨3, 1, 4 * Real.pi, 4 * Real.pi / 3, by
    refine ⟨by norm_num, by ring, by ring, ?_⟩
    field_simp⟩

end Phybook.sphere_surface_to_volume
