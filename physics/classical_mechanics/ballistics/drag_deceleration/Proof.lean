module

public import physics.classical_mechanics.ballistics.drag_deceleration.Formula

public section

namespace Phybook.drag_deceleration

/-- Divide drag by mass. -/
theorem proof : statement := by
  rintro B m C_d A_b a_d ρ v F_d ⟨hm, hC, hA, hB, h1, h2⟩
  simp only [Phybook.air_drag.formula, Phybook.newton_second_law.formula] at *
  refine ⟨hB, ?_⟩
  have ha : a_d = F_d / m := by rw [h2]; field_simp
  rw [ha, h1, hB]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (B m C_d A_b a_d ρ v F_d : ℝ), assumptions B m C_d A_b a_d ρ v F_d := by
  exact ⟨1, 1, 1, 1, 1 / 2, 1, 1, 1 / 2, by norm_num [assumptions,
    Phybook.air_drag.formula,
    Phybook.newton_second_law.formula]⟩

end Phybook.drag_deceleration
