module

public import physics.waves_and_acoustics.standing_waves.closed_pipe_frequency.Formula

public section

namespace Phybook.closed_pipe_frequency

/-- The wavelength must fit the ends of the tube. -/
theorem proof : statement := by
  rintro f_n n c L lam ⟨hl, hn, h1, h2⟩
  simp only [Phybook.wave_speed.formula] at *
  unfold formula
  rw [h2, h1]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (f_n n c L lam : ℝ), assumptions f_n n c L lam := by
  exact ⟨1, 1, 4, 1, 4, by norm_num [assumptions,
    Phybook.wave_speed.formula]⟩

end Phybook.closed_pipe_frequency
