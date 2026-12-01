module

public import physics.waves_and_acoustics.wave_motion.wave_speed.Formula

public section

namespace Phybook.wave_speed

/-- A wave moves one wavelength in one period. -/
theorem proof : statement := by
  rintro v f lam T ⟨_, hf, h⟩
  simp only [Phybook.average_velocity.formula] at *
  unfold formula
  rw [h, hf]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v f lam T : ℝ), assumptions v f lam T := by
  exact ⟨1, 1, 1, 1, by norm_num [assumptions,
    Phybook.average_velocity.formula]⟩

end Phybook.wave_speed
