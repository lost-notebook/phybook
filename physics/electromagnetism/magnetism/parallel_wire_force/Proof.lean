module

public import physics.electromagnetism.magnetism.parallel_wire_force.Formula

public section

namespace Phybook.parallel_wire_force

/-- The first wire's field is at right angles to the second wire. -/
theorem proof : statement := by
  rintro F l μ_0 I_1 I_2 r B ⟨hl, hr, h1, h2⟩
  unfold Phybook.wire_magnetic_field.formula at h1
  unfold Phybook.magnetic_force_on_wire.formula at h2
  unfold formula
  rw [h2, h1, Real.sin_pi_div_two]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (F l μ_0 I_1 I_2 r B : ℝ), assumptions F l μ_0 I_1 I_2 r B := by
  exact ⟨0, 1, 1, 0, 0, 1, 0, by norm_num [assumptions,
    Phybook.wire_magnetic_field.formula, Phybook.magnetic_force_on_wire.formula]⟩

end Phybook.parallel_wire_force
