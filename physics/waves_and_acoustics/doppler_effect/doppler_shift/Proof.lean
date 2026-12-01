module

public import physics.waves_and_acoustics.doppler_effect.doppler_shift.Formula

public section

namespace Phybook.doppler_shift

/-- Both sides use the same wavelength, so it cancels out. -/
theorem proof : statement := by
  rintro f_o f_s c v_o v_s lam ⟨hf, _, hs, _, h1, h2⟩
  simp only [Phybook.wave_speed.formula] at *
  have hd : c - v_s ≠ 0 := by linarith
  unfold formula
  rw [eq_div_iff hd, h1, h2]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (f_o f_s c v_o v_s lam : ℝ), assumptions f_o f_s c v_o v_s lam := by
  exact ⟨1, 1, 1, 0, 0, 1, by norm_num [assumptions,
    Phybook.wave_speed.formula]⟩

end Phybook.doppler_shift
