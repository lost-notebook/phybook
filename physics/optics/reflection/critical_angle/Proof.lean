module

public import physics.optics.reflection.critical_angle.Formula

public section

namespace Phybook.critical_angle

/-- At the critical angle, the light would leave at 90° from the normal. -/
theorem proof : statement := by
  rintro θ_c n_2 n_1 ⟨h1, h2, h3⟩
  simp only [Phybook.snells_law.formula] at *
  rw [Real.sin_pi_div_two, mul_one] at h3
  have hn : 0 < n_1 := h1.trans h2
  unfold formula
  rw [eq_div_iff hn.ne']
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (θ_c n_2 n_1 : ℝ), assumptions θ_c n_2 n_1 := by
  refine ⟨Real.arcsin (1 / 2), 1, 2, one_pos, one_lt_two, ?_⟩
  rw [Phybook.snells_law.formula, Real.sin_arcsin (by norm_num) (by norm_num),
    Real.sin_pi_div_two]
  norm_num

end Phybook.critical_angle
