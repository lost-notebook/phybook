module

public import physics.relativity.relativistic_gravity.gravitational_time_dilation.Formula

public section

namespace Phybook.gravitational_time_dilation

/-- Take the positive square root of the spacetime formula for a still clock. -/
theorem proof : statement := by
  rintro Δτ Δt R_s r G M c_0 ⟨hc, hτ, ht, hr, hR, _, h⟩
  have hb : 0 < 1 - R_s / r := by rw [sub_pos, div_lt_one hr]; exact hR
  have h1 : Δτ ^ 2 = (Δt * Real.sqrt (1 - R_s / r)) ^ 2 := by
    rw [mul_pow, Real.sq_sqrt hb.le]
    apply mul_left_cancel₀ (pow_pos hc 2).ne'
    linear_combination h
  unfold formula
  exact (pow_left_inj₀ hτ (by positivity) two_ne_zero).mp h1

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (Δτ Δt R_s r G M c_0 : ℝ), assumptions Δτ Δt R_s r G M c_0 := by
  exact ⟨1, 1, 0, 1, 0, 1, 1, by norm_num [assumptions,
    Phybook.schwarzschild_radius.formula]⟩

end Phybook.gravitational_time_dilation
