module

public import physics.astrophysics_and_cosmology.orbits.circular_orbit_speed.Formula

public section

namespace Phybook.circular_orbit_speed

/-- Gravity provides the centripetal force. -/
theorem proof : statement := by
  rintro v_o G M r m F ⟨hm, hr, hv, h1, h2⟩
  simp only [Phybook.universal_gravitation.formula, Phybook.centripetal_force.formula] at *
  have h : G * M / r = v_o ^ 2 := by
    apply mul_left_cancel₀ (div_pos hm hr).ne'
    have e : G * M * m / r ^ 2 = m * v_o ^ 2 / r := by rw [← h1, h2]
    calc m / r * (G * M / r) = G * M * m / r ^ 2 := by ring
      _ = m * v_o ^ 2 / r := e
      _ = m / r * v_o ^ 2 := by ring
  unfold formula
  rw [h, Real.sqrt_sq hv]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v_o G M r m F : ℝ), assumptions v_o G M r m F := by
  exact ⟨1, 1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.universal_gravitation.formula,
    Phybook.centripetal_force.formula]⟩

end Phybook.circular_orbit_speed
