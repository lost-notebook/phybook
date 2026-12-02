module

public import physics.electromagnetism.electrostatics.isolated_sphere_capacitance.Formula

public section

namespace Phybook.isolated_sphere_capacitance

/-- The voltage of a charged sphere is `Q / (4 * pi * eps * R)`. -/
theorem proof : statement := by
  rintro C ε R Q V ⟨hR, he, hQ, hV, h⟩
  unfold Phybook.capacitance.formula at h
  unfold formula
  rw [h, hV]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (C ε R Q V : ℝ), assumptions C ε R Q V := by
  refine ⟨4 * Real.pi, 1, 1, 1, 1 / (4 * Real.pi), by norm_num, by norm_num, by norm_num, by ring, ?_⟩
  unfold Phybook.capacitance.formula
  field_simp

end Phybook.isolated_sphere_capacitance
