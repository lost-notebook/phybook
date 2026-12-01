module

public import physics.electromagnetism.electronics.op_amp_gain.Formula

public section

namespace Phybook.op_amp_gain

/-- The voltage divider sends part of the output back to match the input. -/
theorem proof : statement := by
  rintro V_out V_in R_1 R_2 V_m ⟨h1, h2, hV, h3⟩
  unfold Phybook.voltage_divider.formula at h3
  have hs : R_1 + R_2 ≠ 0 := by positivity
  unfold formula
  rw [← hV, h3]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (V_out V_in R_1 R_2 V_m : ℝ), assumptions V_out V_in R_1 R_2 V_m := by
  exact ⟨2, 1, 1, 1, 1, by norm_num [assumptions, Phybook.voltage_divider.formula]⟩

end Phybook.op_amp_gain
