module

public import physics.electromagnetism.circuits.series_resistors.Formula

public section

namespace Phybook.series_resistors

/-- The same current flows through both resistors, and their voltages add up. -/
theorem proof : statement := by
  rintro R_eq R_1 R_2 V V_1 V_2 i ⟨hi, h1, h2, h3, h4⟩
  unfold Phybook.kirchhoff_voltage_law.formula at h1
  unfold Phybook.ohms_law.formula at h2 h3 h4
  simp [Fin.sum_univ_succ] at h1
  unfold formula
  apply mul_left_cancel₀ hi.ne'
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (R_eq R_1 R_2 V V_1 V_2 i : ℝ), assumptions R_eq R_1 R_2 V V_1 V_2 i := by
  exact ⟨2, 1, 1, 2, 1, 1, 1, by norm_num [assumptions, Phybook.ohms_law.formula,
    Phybook.kirchhoff_voltage_law.formula, Fin.sum_univ_succ]⟩

end Phybook.series_resistors
