module

public import physics.astrophysics_and_cosmology.galaxies.galaxy_enclosed_mass.Formula

public section

namespace Phybook.galaxy_enclosed_mass

/-- Rearrange the circular orbit formula to find mass. -/
theorem proof : statement := by
  rintro M v r G ⟨hG, hr, hM, h⟩
  simp only [Phybook.circular_orbit_speed.formula] at *
  unfold formula
  rw [h, Real.sq_sqrt (by positivity)]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (M v r G : ℝ), assumptions M v r G := by
  exact ⟨1, 1, 1, 1, by norm_num [assumptions,
    Phybook.circular_orbit_speed.formula]⟩

end Phybook.galaxy_enclosed_mass
