module

public import physics.fluid_dynamics.drag.terminal_speed.Formula

public section

namespace Phybook.terminal_speed

/-- At a steady speed, drag balances weight. -/
theorem proof : statement := by
  rintro v_t W C_d ρ A_b F_d m a ⟨hC, hρ, hA, _, hv, ha, h1, h2⟩
  unfold Phybook.air_drag.formula at h1
  unfold Phybook.newton_second_law.formula at h2
  have hW : W = C_d * ρ * A_b * v_t ^ 2 / 2 := by
    rw [ha, h1] at h2
    linarith
  have h : 2 * W / (C_d * ρ * A_b) = v_t ^ 2 := by
    rw [hW]
    field_simp
  unfold formula
  rw [h, Real.sqrt_sq hv]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v_t W C_d ρ A_b F_d m a : ℝ), assumptions v_t W C_d ρ A_b F_d m a := by
  exact ⟨1, 1, 2, 1, 1, 1, 1, 0, by norm_num [assumptions, Phybook.air_drag.formula,
    Phybook.newton_second_law.formula]⟩

end Phybook.terminal_speed
