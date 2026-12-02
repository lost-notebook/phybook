module

public import physics.electromagnetism.electromagnetic_waves.radiation_pressure.Formula

public section

namespace Phybook.radiation_pressure

/-- For an absorber, the pressure equals the energy per volume, and the intensity is that energy moving at speed `c`. -/
theorem proof : statement := by
  rintro p I c u ⟨hc, h1, h2⟩
  unfold formula
  rw [h1, h2]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (p I c u : ℝ), assumptions p I c u := by
  exact ⟨1, 1, 1, 1, by norm_num [assumptions]⟩

end Phybook.radiation_pressure
