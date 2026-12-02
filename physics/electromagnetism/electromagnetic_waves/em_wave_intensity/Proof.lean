module

public import physics.electromagnetism.electromagnetic_waves.em_wave_intensity.Formula

public section

namespace Phybook.em_wave_intensity

/-- The average energy per volume moves at speed `c`. -/
theorem proof : statement := by
  rintro I c ε_0 E_0 u ⟨_, _, h1, h2⟩
  unfold formula
  rw [h2, h1]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (I c ε_0 E_0 u : ℝ), assumptions I c ε_0 E_0 u := by
  exact ⟨1 / 2, 1, 1, 1, 1 / 2, by norm_num [assumptions]⟩

end Phybook.em_wave_intensity
