module

public import physics.plasma_physics.plasma_waves.plasma_frequency.Formula

public section

namespace Phybook.plasma_frequency

/-- Compare the electric force with simple harmonic motion. -/
theorem proof : statement := by
  rintro ω_p n_e e ε_0 m_e x a E ⟨hε, hm, hω, hx, h1, h2, h3⟩
  simp only [Phybook.newton_second_law.formula, Phybook.simple_harmonic_motion.formula] at *
  have e1 := h2 0
  have e2 := h3 0
  rw [h1 0, e2] at e1
  have h4 : n_e * e ^ 2 / (ε_0 * m_e) = ω_p ^ 2 := by
    apply mul_right_cancel₀ hx
    field_simp at e1 ⊢
    linarith
  unfold formula
  rw [h4, Real.sqrt_sq hω]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (ω_p n_e e ε_0 m_e : ℝ) (x a E : ℝ → ℝ), assumptions ω_p n_e e ε_0 m_e x a E := by
  refine ⟨1, 1, 1, 1, 1, fun _ => 1, fun _ => -1, fun _ => 1, ?_⟩
  norm_num [assumptions, Phybook.newton_second_law.formula,
    Phybook.simple_harmonic_motion.formula]

end Phybook.plasma_frequency
