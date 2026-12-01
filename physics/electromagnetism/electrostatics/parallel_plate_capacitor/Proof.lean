module

public import physics.electromagnetism.electrostatics.parallel_plate_capacitor.Formula

public section

namespace Phybook.parallel_plate_capacitor

/-- Divide the charge by the voltage from the uniform field. -/
theorem proof : statement := by
  rintro C ε A d Q V E ⟨hε, hA, hd, hQ, hE, h1, h2⟩
  unfold Phybook.uniform_field_voltage.formula at h1
  unfold Phybook.capacitance.formula at h2
  unfold formula
  rw [h2, h1, hE]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (C ε A d Q V E : ℝ), assumptions C ε A d Q V E := by
  exact ⟨1, 1, 1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.uniform_field_voltage.formula, Phybook.capacitance.formula]⟩

end Phybook.parallel_plate_capacitor
