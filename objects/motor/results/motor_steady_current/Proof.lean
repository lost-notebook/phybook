module

public import objects.motor.results.motor_steady_current.Formula

public section

namespace Phybook.motor_steady_current

/-- Put the back-EMF into the motor's voltage balance. -/
theorem proof : statement := by
  rintro i V K_t ω R E_b ⟨hR, _, h1, h2⟩
  unfold Phybook.motor_back_emf.formula at h1
  unfold Phybook.motor_voltage_balance.formula at h2
  unfold formula
  rw [eq_div_iff hR.ne']
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (i V K_t ω R E_b : ℝ), assumptions i V K_t ω R E_b := by
  exact ⟨1, 2, 1, 1, 1, 1, by norm_num [assumptions, Phybook.motor_back_emf.formula,
    Phybook.motor_voltage_balance.formula]⟩

end Phybook.motor_steady_current
