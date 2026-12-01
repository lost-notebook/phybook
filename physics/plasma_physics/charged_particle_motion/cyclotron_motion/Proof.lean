module

public import physics.plasma_physics.charged_particle_motion.cyclotron_motion.Formula

public section

namespace Phybook.cyclotron_motion

/-- The magnetic force provides the centripetal force. -/
theorem proof : statement := by
  rintro ω_c q B m r_c v F ⟨hq, hB, hm, hr, hv, h1, h2, h3⟩
  simp only [Phybook.magnetic_force_on_charge.formula, Phybook.centripetal_force.formula, Phybook.tangential_speed.formula] at *
  rw [Real.sin_pi_div_two, mul_one] at h1
  have h4 : q * B * r_c = m * v := by
    have e : q * v * B = m * v ^ 2 / r_c := by rw [← h1, h2]
    apply mul_left_cancel₀ hv.ne'
    field_simp at e
    nlinarith
  refine ⟨?_, ?_⟩
  · rw [eq_div_iff hm.ne']
    apply mul_right_cancel₀ hr.ne'
    rw [h4, h3]
    ring
  · rw [eq_div_iff (by positivity)]
    linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (ω_c q B m r_c v F : ℝ), assumptions ω_c q B m r_c v F := by
  exact ⟨1, 1, 1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.magnetic_force_on_charge.formula,
    Phybook.centripetal_force.formula,
    Phybook.tangential_speed.formula]⟩

end Phybook.cyclotron_motion
