module

public import physics.plasma_physics.charged_particle_motion.exb_drift_speed.Formula

public section

namespace Phybook.exb_drift_speed

/-- At the drift velocity, electric and magnetic forces balance. -/
theorem proof : statement := by
  rintro v_E E B q F_e F_m ⟨hq, hB, h1, h2, h3⟩
  simp only [Phybook.electric_field.formula, Phybook.magnetic_force_on_charge.formula] at *
  rw [Real.sin_pi_div_two, mul_one] at h2
  unfold formula
  rw [h1, h3, h2]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v_E E B q F_e F_m : ℝ), assumptions v_E E B q F_e F_m := by
  exact ⟨0, 0, 1, 1, 0, 0, by norm_num [assumptions,
    Phybook.electric_field.formula,
    Phybook.magnetic_force_on_charge.formula]⟩

end Phybook.exb_drift_speed
