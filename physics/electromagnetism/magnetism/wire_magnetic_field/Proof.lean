module

public import physics.electromagnetism.magnetism.wire_magnetic_field.Formula

public section

namespace Phybook.wire_magnetic_field

/-- The field has the same strength all the way around a circle centred on the wire. -/
theorem proof : statement := by
  rintro B μ_0 I r Φ_Es Q ε_0 Φ_Bs circ_E dΦ_B circ_B dΦ_E ⟨hr, _, hE, hB, _, _, _, h⟩
  unfold formula
  rw [eq_div_iff (by positivity), ← hB, h, hE]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (B μ_0 I r Φ_Es Q ε_0 Φ_Bs circ_E dΦ_B circ_B dΦ_E : ℝ), assumptions B μ_0 I r Φ_Es Q ε_0 Φ_Bs circ_E dΦ_B circ_B dΦ_E := by
  exact ⟨0, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, by norm_num [assumptions,
    Phybook.maxwell_equations.formula]⟩

end Phybook.wire_magnetic_field
