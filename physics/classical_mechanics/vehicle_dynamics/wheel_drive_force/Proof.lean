module

public import physics.classical_mechanics.vehicle_dynamics.wheel_drive_force.Formula

public section

namespace Phybook.wheel_drive_force

/-- The power at the road is the engine's power times the drivetrain efficiency. -/
theorem proof : statement := by
  rintro F η G τ_e R ω_e ω_w v P_e P_w ⟨hR, hw, _, h1, h2, h3, h4, h5⟩
  simp only [Phybook.rotational_power.formula, Phybook.rolling_without_slipping.formula, Phybook.mechanical_power.formula] at *
  unfold formula
  rw [eq_div_iff hR.ne']
  apply mul_right_cancel₀ hw.ne'
  rw [h3, h1] at h2
  rw [h4, h2] at h5
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (F η G τ_e R ω_e ω_w v P_e P_w : ℝ), assumptions F η G τ_e R ω_e ω_w v P_e P_w := by
  exact ⟨1, 1, 1, 1, 1, 1, 1, 1, 1, 1, by norm_num [assumptions, Phybook.rotational_power.formula, Phybook.rolling_without_slipping.formula, Phybook.mechanical_power.formula]⟩

end Phybook.wheel_drive_force
