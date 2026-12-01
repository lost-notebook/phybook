module

public import physics.classical_mechanics.oscillations.damped_frequency.Formula

public section

namespace Phybook.damped_frequency

/-- The two conditions give the damping rate and angular frequency. -/
theorem proof : statement := by
  rintro γ b m ω_d k ⟨hm, hω, h1, h2⟩
  have hb : b = 2 * m * γ := by
    apply mul_right_cancel₀ hω.ne'
    linarith
  have hγ : γ = b / (2 * m) := by
    rw [hb]
    field_simp
  refine ⟨hγ, ?_⟩
  have h3 : k / m - (b / (2 * m)) ^ 2 = ω_d ^ 2 := by
    rw [← hγ]
    have hk : k = m * (γ ^ 2 + ω_d ^ 2) := by
      rw [hb] at h1
      linarith
    rw [hk]
    field_simp
    ring
  rw [h3, Real.sqrt_sq hω.le]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (γ b m ω_d k : ℝ), assumptions γ b m ω_d k := by
  exact ⟨0, 0, 1, 1, 1, by norm_num [assumptions]⟩

end Phybook.damped_frequency
