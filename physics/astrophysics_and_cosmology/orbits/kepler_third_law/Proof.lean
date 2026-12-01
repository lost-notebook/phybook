module

public import physics.astrophysics_and_cosmology.orbits.kepler_third_law.Formula

public section

namespace Phybook.kepler_third_law

/-- Use orbital speed to find angular speed and then the period. -/
theorem proof : statement := by
  rintro T r G M v_o ω ⟨hr, hG, hM, hω, h1, h2, h3⟩
  simp only [Phybook.circular_orbit_speed.formula, Phybook.tangential_speed.formula, Phybook.oscillation_period.formula] at *
  have hv : (r * ω) ^ 2 = G * M / r := by
    rw [← h2, h1, Real.sq_sqrt (by positivity)]
  have hGM : G * M = r ^ 3 * ω ^ 2 := by
    field_simp at hv
    linarith
  unfold formula
  rw [h3, hGM]
  field_simp
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (T r G M v_o ω : ℝ), assumptions T r G M v_o ω := by
  exact ⟨2 * Real.pi, 1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.circular_orbit_speed.formula,
    Phybook.tangential_speed.formula,
    Phybook.oscillation_period.formula]⟩

end Phybook.kepler_third_law
