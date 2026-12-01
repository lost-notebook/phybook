module

public import physics.astrophysics_and_cosmology.early_universe.background_temperature.Formula

public section

namespace Phybook.background_temperature

/-- Temperature and scale change in opposite ways. -/
theorem proof : statement := by
  rintro T T_0 z a a_0 ⟨ha, _, h1, h2⟩
  unfold formula
  rw [h2, ← mul_div_assoc, eq_div_iff ha.ne', h1]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (T T_0 z a a_0 : ℝ), assumptions T T_0 z a a_0 := by
  exact ⟨1, 1, 0, 1, 1, by norm_num [assumptions]⟩

end Phybook.background_temperature
