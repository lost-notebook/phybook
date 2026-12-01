module

public import physics.fluid_dynamics.lift.glide_ratio.Formula

public section

namespace Phybook.glide_ratio

/-- Drag balances weight along the flight path, and lift balances it across the path. -/
theorem proof : statement := by
  rintro d h L F_d W W_par W_perp γ m a ⟨hW, _, hh, hD, ha, hg, ⟨h1, h2⟩, h3, h4⟩
  unfold Phybook.newton_second_law.formula at h3 h4
  rw [ha] at h3 h4
  have e1 : F_d = W * Real.sin γ := by linarith
  have e2 : L = W * Real.cos γ := by linarith
  unfold formula
  rw [div_eq_div_iff hh.ne' hD.ne', e1, e2]
  linear_combination -W * hg

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (d h L F_d W W_par W_perp γ m a : ℝ), assumptions d h L F_d W W_par W_perp γ m a := by
  refine ⟨1, 1, Real.sqrt 2 / 2, Real.sqrt 2 / 2, 1, Real.sqrt 2 / 2, Real.sqrt 2 / 2,
    Real.pi / 4, 1, 0, ?_⟩
  have h : (0 : ℝ) < Real.sqrt 2 / 2 := by positivity
  refine ⟨one_pos, one_pos, one_pos, h, rfl, ?_, ⟨?_, ?_⟩, ?_, ?_⟩ <;>
    simp [Phybook.newton_second_law.formula]

end Phybook.glide_ratio
