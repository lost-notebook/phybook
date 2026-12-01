module

public import physics.electromagnetism.electromagnetic_waves.electromagnetic_wave_speed.Formula

public section

namespace Phybook.electromagnetic_wave_speed

/-- Combine the two links between electric and magnetic fields. -/
theorem proof : statement := by
  rintro c_0 ε_0 μ_0 E B ⟨he, hm, hc, hB, h1, h2⟩
  have h3 : ε_0 * μ_0 * c_0 ^ 2 = 1 := by
    apply mul_right_cancel₀ hB.ne'
    rw [h1] at h2
    linarith
  have h4 : ε_0 * μ_0 = (1 / c_0) ^ 2 := by
    field_simp
    linarith
  unfold formula
  rw [h4, Real.sqrt_sq (by positivity)]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (c_0 ε_0 μ_0 E B : ℝ), assumptions c_0 ε_0 μ_0 E B := by
  exact ⟨1, 1, 1, 1, 1, by norm_num [assumptions]⟩

end Phybook.electromagnetic_wave_speed
