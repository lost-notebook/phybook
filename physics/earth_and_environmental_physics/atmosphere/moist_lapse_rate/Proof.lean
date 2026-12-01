module

public import physics.earth_and_environmental_physics.atmosphere.moist_lapse_rate.Formula

public section

namespace Phybook.moist_lapse_rate

/-- Remove the change in water vapour from the two equations, then solve for cooling. -/
theorem proof : statement := by
  rintro Γ_m g c_p L q_s R_d T γ dT_dz dq_dz ⟨hc, hR, hT, hg, h1, h2, h3⟩
  have e : g / c_p * (1 + L * q_s / (R_d * T)) =
      g / c_p + g * (L * q_s) / (R_d * c_p * T) := by
    field_simp
  unfold formula
  rw [eq_div_iff (by linarith), e, h1]
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (Γ_m g c_p L q_s R_d T γ dT_dz dq_dz : ℝ), assumptions Γ_m g c_p L q_s R_d T γ dT_dz dq_dz := by
  exact ⟨1, 1, 1, 1, 0, 1, 1, 0, -1, 0, by norm_num [assumptions]⟩

end Phybook.moist_lapse_rate
