module

public import objects.playground_swing.results.playground_swing_speed.Formula

public section

namespace Phybook.playground_swing_speed

/-- Gravitational energy at the top becomes kinetic energy at the bottom. -/
theorem proof : statement := by
  rintro v g L θ_0 m K_i U_i K_f U_f ⟨hm, hv, h1, h2, h3, h4, h5⟩
  simp only [Phybook.kinetic_energy.formula, Phybook.gravitational_potential_energy.formula, Phybook.mechanical_energy_conservation.formula] at *
  have h : 2 * g * L * (1 - Real.cos θ_0) = v ^ 2 := by
    apply mul_left_cancel₀ hm.ne'
    rw [h1, h2, h3, h4] at h5
    linarith
  unfold formula
  rw [h, Real.sqrt_sq hv]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v g L θ_0 m K_i U_i K_f U_f : ℝ), assumptions v g L θ_0 m K_i U_i K_f U_f := by
  exact ⟨0, 1, 1, 0, 1, 0, 0, 0, 0, by norm_num [assumptions, Phybook.kinetic_energy.formula, Phybook.gravitational_potential_energy.formula, Phybook.mechanical_energy_conservation.formula]⟩

end Phybook.playground_swing_speed
