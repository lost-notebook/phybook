module

public import physics.statistical_mechanics.kinetic_theory.rms_molecular_speed.Formula

public section

namespace Phybook.rms_molecular_speed

/-- Write the average kinetic energy using RMS speed. -/
theorem proof : statement := by
  rintro v_rms k_B T m K_av ⟨hm, hv, h1, h2⟩
  simp only [Phybook.molecular_energy.formula, Phybook.kinetic_energy.formula] at *
  have h : 3 * k_B * T / m = v_rms ^ 2 := by
    rw [div_eq_iff hm.ne']
    linarith
  unfold formula
  rw [h, Real.sqrt_sq hv]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v_rms k_B T m K_av : ℝ), assumptions v_rms k_B T m K_av := by
  exact ⟨1, 1, 1, 3, 3 / 2, by norm_num [assumptions,
    Phybook.molecular_energy.formula,
    Phybook.kinetic_energy.formula]⟩

end Phybook.rms_molecular_speed
