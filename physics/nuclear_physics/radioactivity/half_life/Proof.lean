module

public import physics.nuclear_physics.radioactivity.half_life.Formula

public section

namespace Phybook.half_life

/-- Set the number left to half the starting number, then take the logarithm. -/
theorem proof : statement := by
  rintro t_h lam N_0 ⟨hl, hN, h⟩
  simp only [Phybook.radioactive_decay.formula] at *
  have e : Real.exp (-lam * t_h) = 1 / 2 := by
    apply mul_left_cancel₀ hN.ne'
    linarith
  have e2 := congrArg Real.log e
  rw [Real.log_exp, one_div, Real.log_inv] at e2
  unfold formula
  rw [eq_div_iff hl.ne']
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (t_h lam N_0 : ℝ), assumptions t_h lam N_0 := by
  refine ⟨Real.log 2, 1, 1, one_pos, one_pos, ?_⟩
  rw [Phybook.radioactive_decay.formula, neg_one_mul, Real.exp_neg, Real.exp_log two_pos]
  norm_num

end Phybook.half_life
