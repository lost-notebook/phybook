module

public import physics.astrophysics_and_cosmology.orbits.escape_speed.Formula

public section

namespace Phybook.escape_speed

/-- Set the total mechanical energy to zero. -/
theorem proof : statement := by
  rintro v_e G M r m K U ⟨hm, hr, hv, h1, h2, h3⟩
  simp only [Phybook.kinetic_energy.formula, Phybook.gravitational_potential_energy_general.formula, Phybook.mechanical_energy_conservation.formula] at *
  have h : 2 * G * M / r = v_e ^ 2 := by
    apply mul_left_cancel₀ hm.ne'
    have e : m * v_e ^ 2 / 2 = G * M * m / r := by linarith
    calc m * (2 * G * M / r) = 2 * (G * M * m / r) := by ring
      _ = m * v_e ^ 2 := by rw [← e]; ring
  unfold formula
  rw [h, Real.sqrt_sq hv]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v_e G M r m K U : ℝ), assumptions v_e G M r m K U := by
  exact ⟨2, 2, 1, 1, 1, 2, -2, by norm_num [assumptions,
    Phybook.kinetic_energy.formula,
    Phybook.gravitational_potential_energy_general.formula,
    Phybook.mechanical_energy_conservation.formula]⟩

end Phybook.escape_speed
