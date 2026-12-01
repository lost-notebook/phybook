module

public import physics.condensed_matter.lattice_vibrations.lattice_wave_frequency.Formula

public section

namespace Phybook.lattice_wave_frequency

/-- Use the peak of the wave, then simplify the cosine. -/
theorem proof : statement := by
  rintro ω K m k a ⟨hK, hm, hω, h⟩
  have h0 := h 0
  rw [zero_add, zero_sub, Real.cos_neg, Real.cos_zero] at h0
  have hc : Real.cos (k * a) = 1 - 2 * Real.sin (k * a / 2) ^ 2 := by
    have e : k * a = 2 * (k * a / 2) := by ring
    rw [e, Real.cos_two_mul, ← e]
    have := Real.sin_sq_add_cos_sq (k * a / 2)
    linarith
  rw [hc] at h0
  have h1 : ω ^ 2 = (2 * Real.sqrt (K / m) * |Real.sin (k * a / 2)|) ^ 2 := by
    rw [mul_pow, mul_pow, Real.sq_sqrt (by positivity), sq_abs]
    field_simp
    linarith
  unfold formula
  exact (pow_left_inj₀ hω (by positivity) two_ne_zero).mp h1

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (ω K m k a : ℝ), assumptions ω K m k a := by
  refine ⟨0, 1, 1, 0, 1, one_pos, one_pos, le_rfl, fun θ => ?_⟩
  simp
  ring

end Phybook.lattice_wave_frequency
