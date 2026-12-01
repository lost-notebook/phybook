module

public import physics.electromagnetism.circuits.rlc_resonance.Formula

public section

namespace Phybook.rlc_resonance

/-- The inductor and capacitor effects cancel when they're equal. -/
theorem proof : statement := by
  rintro ω_0 L C ⟨hω, hL, hC, h⟩
  have h1 : ω_0 ^ 2 * (L * C) = 1 := by
    field_simp at h
    linarith
  have h2 : (ω_0 * Real.sqrt (L * C)) ^ 2 = 1 := by
    rw [mul_pow, Real.sq_sqrt (by positivity), h1]
  have h3 : 0 < Real.sqrt (L * C) := Real.sqrt_pos.mpr (by positivity)
  have h4 : ω_0 * Real.sqrt (L * C) = 1 := by
    have h5 : 0 < ω_0 * Real.sqrt (L * C) := by positivity
    nlinarith
  unfold formula
  rw [eq_div_iff h3.ne', h4]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (ω_0 L C : ℝ), assumptions ω_0 L C := by
  exact ⟨1, 1, 1, by norm_num [assumptions]⟩

end Phybook.rlc_resonance
