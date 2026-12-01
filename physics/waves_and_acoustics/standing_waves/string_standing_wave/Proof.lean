module

public import physics.waves_and_acoustics.standing_waves.string_standing_wave.Formula

public section

namespace Phybook.string_standing_wave

/-- A whole number of half wavelengths fits on the string. -/
theorem proof : statement := by
  rintro f_n n v L lam ⟨hl, hn, h1, h2⟩
  simp only [Phybook.wave_speed.formula] at *
  unfold formula
  rw [h2, h1]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (f_n n v L lam : ℝ), assumptions f_n n v L lam := by
  exact ⟨1, 1, 2, 1, 2, by norm_num [assumptions,
    Phybook.wave_speed.formula]⟩

end Phybook.string_standing_wave
