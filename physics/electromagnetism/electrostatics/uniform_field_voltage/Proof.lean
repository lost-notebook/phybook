module

public import physics.electromagnetism.electrostatics.uniform_field_voltage.Formula

public section

namespace Phybook.uniform_field_voltage

/-- The work for each unit of charge is the field times the distance. -/
theorem proof : statement := by
  rintro V_ab E d F q W_ab ⟨hq, _, _, h1, h2, h3⟩
  unfold Phybook.electric_field.formula at h1
  unfold Phybook.work.formula at h2
  unfold Phybook.voltage.formula at h3
  unfold formula
  rw [h3, h2, h1, Real.cos_zero]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (V_ab E d F q W_ab : ℝ), assumptions V_ab E d F q W_ab := by
  exact ⟨1, 1, 1, 1, 1, 1, by norm_num [assumptions, Phybook.electric_field.formula,
    Phybook.work.formula, Phybook.voltage.formula]⟩

end Phybook.uniform_field_voltage
