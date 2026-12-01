module

public import physics.electromagnetism.electric_motors.motor_voltage_balance.Formula

public section

namespace Phybook.motor_voltage_balance

/-- The motor's voltage equals the drop across its resistance plus the back-EMF. -/
theorem proof : statement := by
  rintro V i R E_b V_R ⟨_, h1, h2⟩
  unfold Phybook.ohms_law.formula at h1
  unfold Phybook.kirchhoff_voltage_law.formula at h2
  simp [Fin.sum_univ_succ] at h2
  unfold formula
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (V i R E_b V_R : ℝ), assumptions V i R E_b V_R := by
  exact ⟨2, 1, 1, 1, 1, by norm_num [assumptions, Phybook.ohms_law.formula,
    Phybook.kirchhoff_voltage_law.formula, Fin.sum_univ_succ]⟩

end Phybook.motor_voltage_balance
