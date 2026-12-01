module

public import physics.relativity.time_dilation_and_length_contraction.time_dilation.Formula

public section

namespace Phybook.time_dilation

/-- Compare the light clock's path in both frames. -/
theorem proof : statement := by
  rintro Δt γ Δτ v c_0 ⟨hc, hv, hlt, ht, hτ, h1, h2⟩
  simp only [Phybook.lorentz_factor.formula] at *
  have hb : 0 < 1 - v ^ 2 / c_0 ^ 2 := by
    rw [sub_pos, div_lt_one (by positivity)]
    nlinarith
  have hs := Real.sqrt_pos.mpr hb
  have h3 : (Real.sqrt (1 - v ^ 2 / c_0 ^ 2) * Δt) ^ 2 = Δτ ^ 2 := by
    rw [mul_pow, Real.sq_sqrt hb.le]
    field_simp
    linarith
  have h4 := (pow_left_inj₀ (by positivity) hτ.le two_ne_zero).mp h3
  unfold formula
  rw [h1, ← h4, ← mul_assoc, one_div_mul_cancel hs.ne', one_mul]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (Δt γ Δτ v c_0 : ℝ), assumptions Δt γ Δτ v c_0 := by
  exact ⟨1, 1, 1, 0, 1, by norm_num [assumptions,
    Phybook.lorentz_factor.formula]⟩

end Phybook.time_dilation
