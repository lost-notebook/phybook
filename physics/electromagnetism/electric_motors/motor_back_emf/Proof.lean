module

public import physics.electromagnetism.electric_motors.motor_back_emf.Formula

public section

namespace Phybook.motor_back_emf

/-- The electrical power turned into motion equals torque times angular speed. -/
theorem proof : statement := by
  rintro E_b K_t ω i τ ⟨hi, _, h1, _, h3⟩
  unfold Phybook.dc_motor_torque.formula at h1
  unfold Phybook.rotational_power.formula at h3
  unfold formula
  apply mul_right_cancel₀ hi
  rw [h3, h1]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (E_b K_t ω i τ : ℝ), assumptions E_b K_t ω i τ := by
  exact ⟨1, 1, 1, 1, 1, by norm_num [assumptions, Phybook.dc_motor_torque.formula,
    Phybook.electrical_power.formula, Phybook.rotational_power.formula]⟩

end Phybook.motor_back_emf
