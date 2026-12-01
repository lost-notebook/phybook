module

public import physics.classical_mechanics.oscillations.spring_oscillator_period.Formula

public section

namespace Phybook.spring_oscillator_period

/-- Compare the spring's acceleration with simple harmonic motion. -/
theorem proof : statement := by
  rintro T m k ω a x F ⟨hm, hk, hω, hx, h1, h2, h3, h4⟩
  simp only [Phybook.simple_harmonic_motion.formula, Phybook.spring_force.formula, Phybook.newton_second_law.formula, Phybook.oscillation_period.formula] at *
  have e1 := h1 0
  have e2 := h2 0
  have e3 := h3 0
  have h5 : k = m * ω ^ 2 := by
    apply mul_right_cancel₀ hx
    rw [e2, e1] at e3
    linarith
  have h6 : m / k = (1 / ω) ^ 2 := by
    rw [h5]
    field_simp
  unfold formula
  rw [h4, h6, Real.sqrt_sq (by positivity)]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (T m k ω : ℝ) (a x F : ℝ → ℝ), assumptions T m k ω a x F := by
  refine ⟨2 * Real.pi, 1, 1, 1, fun t => -Real.cos t, fun t => Real.cos t,
    fun t => -Real.cos t, ?_⟩
  simp [assumptions, Phybook.simple_harmonic_motion.formula, Phybook.spring_force.formula,
    Phybook.newton_second_law.formula, Phybook.oscillation_period.formula]

end Phybook.spring_oscillator_period
