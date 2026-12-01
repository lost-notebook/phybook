module

public import objects.guitar_string.results.guitar_string_frequency.Formula

public section

namespace Phybook.guitar_string_frequency

/-- Put the wave speed into the first harmonic's formula. -/
theorem proof : statement := by
  rintro f_1 F_T μ L v ⟨_, _, h1, h2⟩
  simp only [Phybook.string_wave_speed.formula, Phybook.string_standing_wave.formula] at *
  unfold formula
  rw [h2, h1, one_mul]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (f_1 F_T μ L v : ℝ), assumptions f_1 F_T μ L v := by
  exact ⟨1 / 2, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.string_wave_speed.formula,
    Phybook.string_standing_wave.formula]⟩

end Phybook.guitar_string_frequency
