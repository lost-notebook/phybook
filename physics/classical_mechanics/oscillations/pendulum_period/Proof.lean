module

public import physics.classical_mechanics.oscillations.pendulum_period.Formula

public section

namespace Phybook.pendulum_period

/-- Compare the small-swing equation with simple harmonic motion. -/
theorem proof : statement := by
  rintro T L g ω a θ ⟨hL, hg, hω, hθ, h1, h2, h3⟩
  simp only [Phybook.simple_harmonic_motion.formula, Phybook.oscillation_period.formula] at *
  have h4 : g / L = ω ^ 2 := by
    apply mul_right_cancel₀ hθ
    have e1 := h1 0
    rw [h2 0] at e1
    linarith
  have h5 : L / g = (1 / ω) ^ 2 := by
    rw [one_div, inv_pow, ← h4, inv_div]
  unfold formula
  rw [h3, h5, Real.sqrt_sq (by positivity)]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (T L g ω : ℝ) (a θ : ℝ → ℝ), assumptions T L g ω a θ := by
  refine ⟨2 * Real.pi, 1, 1, 1, fun t => -Real.cos t, fun t => Real.cos t, ?_⟩
  simp [assumptions, Phybook.simple_harmonic_motion.formula, Phybook.oscillation_period.formula]

end Phybook.pendulum_period
