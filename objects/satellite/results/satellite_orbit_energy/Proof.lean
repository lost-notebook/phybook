module

public import objects.satellite.results.satellite_orbit_energy.Formula

public section

namespace Phybook.satellite_orbit_energy

/-- Add kinetic and gravitational energy, using the orbital speed. -/
theorem proof : statement := by
  rintro E G M m r v_o K U ⟨hG, hM, hr, h1, h2, h3, h4⟩
  simp only [Phybook.circular_orbit_speed.formula, Phybook.kinetic_energy.formula, Phybook.gravitational_potential_energy_general.formula] at *
  unfold formula
  rw [h4, h2, h3, h1, Real.sq_sqrt (by positivity)]
  field_simp
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (E G M m r v_o K U : ℝ), assumptions E G M m r v_o K U := by
  exact ⟨-1 / 2, 1, 1, 1, 1, 1, 1 / 2, -1, by norm_num [assumptions,
    Phybook.circular_orbit_speed.formula,
    Phybook.kinetic_energy.formula,
    Phybook.gravitational_potential_energy_general.formula]⟩

end Phybook.satellite_orbit_energy
