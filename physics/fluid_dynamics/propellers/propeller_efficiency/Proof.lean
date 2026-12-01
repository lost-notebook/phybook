module

public import physics.fluid_dynamics.propellers.propeller_efficiency.Formula

public section

namespace Phybook.propeller_efficiency

/-- Divide useful power by shaft power, and many values cancel. -/
theorem proof : statement := by
  rintro η J_p C_T C_Q ρ n D T Q v ω P_u P_s ⟨hQ, hρ, hn, hD, h1, h2, h3, h4, h5, h6, h7⟩
  simp only [Phybook.advance_ratio.formula, Phybook.propeller_thrust.formula, Phybook.propeller_torque.formula, Phybook.spin_rate.formula, Phybook.mechanical_power.formula, Phybook.rotational_power.formula] at *
  have hπ := Real.pi_pos
  unfold formula
  rw [h7, h5, h6, h4, h2, h3, h1]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (η J_p C_T C_Q ρ n D T Q v ω P_u P_s : ℝ), assumptions η J_p C_T C_Q ρ n D T Q v ω P_u P_s := by
  exact ⟨0, 0, 1, 1, 1, 1, 1, 1, 1, 0, _, 0, _, one_pos, one_pos, one_pos, one_pos, by
    norm_num [Phybook.advance_ratio.formula], by norm_num [Phybook.propeller_thrust.formula],
    by norm_num [Phybook.propeller_torque.formula], rfl,
    by norm_num [Phybook.mechanical_power.formula], rfl, by norm_num⟩

end Phybook.propeller_efficiency
