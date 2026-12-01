module

public import physics.electromagnetism.electrostatics.point_charge_field.Formula

public section

namespace Phybook.point_charge_field

/-- Divide Coulomb's force by the test charge. -/
theorem proof : statement := by
  rintro E k Q r F q ⟨hq, hr, h1, h2⟩
  unfold Phybook.coulombs_law.formula at h1
  unfold Phybook.electric_field.formula at h2
  unfold formula
  rw [h2, h1]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (E k Q r F q : ℝ), assumptions E k Q r F q := by
  exact ⟨1, 1, 1, 1, 1, 1, by norm_num [assumptions, Phybook.coulombs_law.formula,
    Phybook.electric_field.formula]⟩

end Phybook.point_charge_field
