module

public import physics.optics.lasers.laser_threshold.Formula

public section

namespace Phybook.laser_threshold

/-- Take the logarithm of the round-trip balance. -/
theorem proof : statement := by
  rintro g_th a_l R_1 R_2 L ⟨h1, h2, hL, h⟩
  have hR : 0 < R_1 * R_2 := mul_pos h1 h2
  have h3 := congrArg Real.log h
  rw [Real.log_mul hR.ne' (Real.exp_ne_zero _), Real.log_exp, Real.log_one] at h3
  have h4 : Real.log (R_1 * R_2) / (2 * L) = a_l - g_th := by
    rw [div_eq_iff (by positivity)]
    linarith
  unfold formula
  rw [h4]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (g_th a_l R_1 R_2 L : ℝ), assumptions g_th a_l R_1 R_2 L := by
  exact ⟨0, 0, 1, 1, 1, by norm_num [assumptions]⟩

end Phybook.laser_threshold
