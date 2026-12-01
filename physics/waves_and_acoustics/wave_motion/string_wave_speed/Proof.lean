module

public import physics.waves_and_acoustics.wave_motion.string_wave_speed.Formula

public section

namespace Phybook.string_wave_speed

/-- The tension gives the centripetal force on a small arc of string. -/
theorem proof : statement := by
  rintro v F_T μ R θ m F_c ⟨hμ, hR, hθ, hv, h1, h2, h3⟩
  simp only [Phybook.centripetal_force.formula] at *
  have h4 : F_T = μ * v ^ 2 := by
    have e : 2 * F_T * θ = μ * (2 * R * θ) * v ^ 2 / R := by rw [← h1, ← h2, h3]
    apply mul_left_cancel₀ (mul_pos two_pos hθ).ne'
    field_simp at e ⊢
    linarith
  unfold formula
  rw [h4, mul_div_cancel_left₀ _ hμ.ne', Real.sqrt_sq hv]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v F_T μ R θ m F_c : ℝ), assumptions v F_T μ R θ m F_c := by
  exact ⟨1, 1, 1, 1, 1, 2, 2, by norm_num [assumptions,
    Phybook.centripetal_force.formula]⟩

end Phybook.string_wave_speed
