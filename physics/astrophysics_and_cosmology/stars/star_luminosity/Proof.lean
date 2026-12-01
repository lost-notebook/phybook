module

public import physics.astrophysics_and_cosmology.stars.star_luminosity.Formula

public section

namespace Phybook.star_luminosity

/-- Use the surface area of a sphere. -/
theorem proof : statement := by
  rintro Lum σ R T ⟨_, _, _, h⟩
  simp only [Phybook.stefan_boltzmann_law.formula] at *
  unfold formula
  rw [h]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (Lum σ R T : ℝ), assumptions Lum σ R T := by
  refine ⟨_, 1, 1, 1, one_pos, one_pos, one_pos, rfl⟩

end Phybook.star_luminosity
