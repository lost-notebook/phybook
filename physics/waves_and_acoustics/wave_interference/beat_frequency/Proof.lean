module

public import physics.waves_and_acoustics.wave_interference.beat_frequency.Formula

public section

namespace Phybook.beat_frequency

/-- The loudness peaks twice in each cosine cycle. -/
theorem proof : statement := by
  rintro f_b f_1 f_2 f_c ⟨h1, h2⟩
  unfold formula
  rw [h2, h1]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (f_b f_1 f_2 f_c : ℝ), assumptions f_b f_1 f_2 f_c := by
  exact ⟨0, 1, 1, 0, by norm_num [assumptions]⟩

end Phybook.beat_frequency
