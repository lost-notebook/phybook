module

public import physics.electromagnetism.electrostatics.capacitor_energy.Formula

public section

namespace Phybook.capacitor_energy

/-- Add up the work needed to move each small bit of charge. -/
theorem proof : statement := by
  rintro U C V Q ⟨hC, hV, h1, hU⟩
  unfold Phybook.capacitance.formula at h1
  have hQ : Q = C * V := by rw [h1]; field_simp
  unfold formula
  rw [hU, intervalIntegral.integral_div, integral_id, hQ]
  field_simp
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (U C V Q : ℝ), assumptions U C V Q := by
  refine ⟨_, 1, 1, 1, one_pos, one_pos, ?_, rfl⟩
  norm_num [Phybook.capacitance.formula]

end Phybook.capacitor_energy
