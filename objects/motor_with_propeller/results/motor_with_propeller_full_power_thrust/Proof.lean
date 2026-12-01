module

public import objects.motor_with_propeller.results.motor_with_propeller_full_power_thrust.Formula

public section

namespace Phybook.motor_with_propeller_full_power_thrust

/-- The torque balance is a quadratic equation in the spin speed. Its other solution isn't positive. -/
theorem proof : statement := by
  rintro a b c n T C_T C_Q ρ D K_t R r emf τ_f V i E_b ω τ Q
    ⟨hCQ, hρ, hD, hK, hR, hr, hn, ha, hb, hc, h1, h2, h3, h4, h5, h6, h7, h8⟩
  unfold Phybook.battery_terminal_voltage.formula at h1
  unfold Phybook.motor_voltage_balance.formula at h2
  unfold Phybook.motor_back_emf.formula at h3
  unfold Phybook.spin_rate.formula at h4
  unfold Phybook.dc_motor_torque.formula at h5
  unfold Phybook.motor_shaft_torque.formula at h6
  unfold Phybook.propeller_torque.formula at h7
  have hRr : 0 < R + r := by linarith
  have hapos : 0 < a := by rw [ha]; positivity
  have hbpos : 0 ≤ b := by rw [hb]; positivity
  have hi : i = (emf - K_t * (2 * Real.pi * n)) / (R + r) := by
    rw [eq_div_iff hRr.ne', ← h4, ← h3]
    linarith
  have hq : c = a * n ^ 2 + b * n := by
    have e1 : a * n ^ 2 = Q := by rw [ha, h7]; ring
    rw [e1, h6, h5, hi, hb, hc]
    ring
  have hs : b ^ 2 + 4 * a * c = (2 * a * n + b) ^ 2 := by
    rw [hq]
    ring
  refine ⟨ha, hb, hc, ?_, h8⟩
  rw [hs, Real.sqrt_sq (by positivity)]
  field_simp
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (a b c n T C_T C_Q ρ D K_t R r emf τ_f V i E_b ω τ Q : ℝ), assumptions a b c n T C_T C_Q ρ D K_t R r emf τ_f V i E_b ω τ Q := by
  refine ⟨1, 2 * Real.pi, 0, 0, 0, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, ?_⟩
  norm_num [assumptions, Phybook.battery_terminal_voltage.formula,
    Phybook.motor_voltage_balance.formula, Phybook.motor_back_emf.formula,
    Phybook.spin_rate.formula, Phybook.dc_motor_torque.formula,
    Phybook.motor_shaft_torque.formula, Phybook.propeller_torque.formula,
    Phybook.propeller_thrust.formula]

end Phybook.motor_with_propeller_full_power_thrust
