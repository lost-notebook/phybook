module

public import physics.electromagnetism.electromagnetic_waves.em_wave_field_ratio.Formula

public section

namespace Phybook.em_wave_field_ratio

/-- Faraday's law gives `B_0 = (k / ω) * E_0`, and the wave speed is `ω / k`. -/
theorem proof : statement := by
  rintro E_0 B_0 c k ω ⟨hk, hw, hB, hc⟩
  unfold formula
  rw [hc, hB]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (E_0 B_0 c k ω : ℝ), assumptions E_0 B_0 c k ω := by
  exact ⟨1, 1, 1, 1, 1, by norm_num [assumptions]⟩

end Phybook.em_wave_field_ratio
