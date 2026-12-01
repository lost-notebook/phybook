module

public import physics.waves_and_acoustics.wave_motion.string_wave_power.Formula

public section

namespace Phybook.string_wave_power

/-- The energy in each metre moves along at the wave speed. -/
theorem proof : statement := by
  rintro P μ ω A v u ⟨_, _, h1, h2⟩
  unfold formula
  rw [h2, h1]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (P μ ω A v u : ℝ), assumptions P μ ω A v u := by
  exact ⟨1 / 2, 1, 1, 1, 1, 1 / 2, by norm_num [assumptions]⟩

end Phybook.string_wave_power
