module

public import physics.classical_mechanics.statics.tipping_angle.Formula

public section

namespace Phybook.tipping_angle

/-- The two parts of the weight have balanced torques about the lower edge. -/
theorem proof : statement := by
  rintro θ b h W W_par W_perp ⟨hW, hh, hc, h1, h2⟩
  simp only [Phybook.weight_on_slope.formula, Phybook.torque_equilibrium.formula] at *
  simp [Fin.sum_univ_succ] at h2
  rw [h1.1, h1.2] at h2
  unfold formula
  rw [Real.tan_eq_sin_div_cos, div_eq_div_iff hc.ne' hh.ne']
  apply mul_left_cancel₀ hW.ne'
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (θ b h W W_par W_perp : ℝ), assumptions θ b h W W_par W_perp := by
  exact ⟨0, 0, 1, 1, 0, 1, by norm_num [assumptions, Phybook.weight_on_slope.formula,
    Phybook.torque_equilibrium.formula, Fin.sum_univ_succ]⟩

end Phybook.tipping_angle
