module

public import physics.fluid_dynamics.pressure.hydraulic_press.Formula

public section

namespace Phybook.hydraulic_press

/-- Both pistons feel the same increase in pressure. -/
theorem proof : statement := by
  rintro F_2 F_1 A_2 A_1 Δp_1 Δp_2 ⟨hA1, hA2, h1, h2, h3⟩
  unfold Phybook.fluid_pressure.formula at h1 h2
  unfold Phybook.pascals_principle.formula at h3
  unfold formula
  rw [h1, h2] at h3
  field_simp at h3 ⊢
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (F_2 F_1 A_2 A_1 Δp_1 Δp_2 : ℝ), assumptions F_2 F_1 A_2 A_1 Δp_1 Δp_2 := by
  exact ⟨2, 1, 2, 1, 1, 1, by norm_num [assumptions, Phybook.fluid_pressure.formula,
    Phybook.pascals_principle.formula]⟩

end Phybook.hydraulic_press
