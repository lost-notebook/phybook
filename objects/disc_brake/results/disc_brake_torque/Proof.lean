module

public import objects.disc_brake.results.disc_brake_torque.Formula

public section

namespace Phybook.disc_brake_torque

/-- Add the torques from both pads. -/
theorem proof : statement := by
  rintro τ μ_k N r f_k τ_1 ⟨_, h1, h2, h3⟩
  simp only [Phybook.kinetic_friction.formula, Phybook.torque.formula] at *
  unfold formula
  rw [h3, h2, h1, Real.sin_pi_div_two]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (τ μ_k N r f_k τ_1 : ℝ), assumptions τ μ_k N r f_k τ_1 := by
  exact ⟨2, 1, 1, 1, 1, 1, by norm_num [assumptions, Phybook.kinetic_friction.formula, Phybook.torque.formula]⟩

end Phybook.disc_brake_torque
