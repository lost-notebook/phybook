module

public import physics.electromagnetism.circuits.voltage_divider.Formula

public section

namespace Phybook.voltage_divider

/-- The same current flows through both resistors. -/
theorem proof : statement := by
  rintro V_out V_in R_1 R_2 R_eq i ⟨h1, h2, h3, h4, h5⟩
  unfold Phybook.series_resistors.formula at h3
  unfold Phybook.ohms_law.formula at h4 h5
  have hs : R_1 + R_2 ≠ 0 := by positivity
  unfold formula
  rw [h5, h4, h3]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (V_out V_in R_1 R_2 R_eq i : ℝ), assumptions V_out V_in R_1 R_2 R_eq i := by
  exact ⟨1, 2, 1, 1, 2, 1, by norm_num [assumptions, Phybook.series_resistors.formula,
    Phybook.ohms_law.formula]⟩

end Phybook.voltage_divider
