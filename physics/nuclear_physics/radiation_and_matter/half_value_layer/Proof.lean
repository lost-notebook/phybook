module

public import physics.nuclear_physics.radiation_and_matter.half_value_layer.Formula

public section

namespace Phybook.half_value_layer

/-- Set the intensity to half its starting value, then take the logarithm. -/
theorem proof : statement := by
  rintro x_h μ I_0 ⟨hl, hN, h⟩
  simp only [Phybook.radiation_attenuation.formula] at *
  have e : Real.exp (-μ * x_h) = 1 / 2 := by
    apply mul_left_cancel₀ hN.ne'
    linarith
  have e2 := congrArg Real.log e
  rw [Real.log_exp, one_div, Real.log_inv] at e2
  unfold formula
  rw [eq_div_iff hl.ne']
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (x_h μ I_0 : ℝ), assumptions x_h μ I_0 := by
  refine ⟨Real.log 2, 1, 1, one_pos, one_pos, ?_⟩
  rw [Phybook.radiation_attenuation.formula, neg_one_mul, Real.exp_neg, Real.exp_log two_pos]
  norm_num

end Phybook.half_value_layer
