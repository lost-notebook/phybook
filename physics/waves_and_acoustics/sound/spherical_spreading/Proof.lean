module

public import physics.waves_and_acoustics.sound.spherical_spreading.Formula

public section

namespace Phybook.spherical_spreading

/-- The power spreads over the surface of a sphere. -/
theorem proof : statement := by
  rintro I P r A ⟨_, h1, h2⟩
  simp only [Phybook.sound_intensity.formula] at *
  unfold formula
  rw [h2, h1]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (I P r A : ℝ), assumptions I P r A := by
  exact ⟨0, 0, 1, _, one_pos, rfl, by norm_num [Phybook.sound_intensity.formula]⟩

end Phybook.spherical_spreading
