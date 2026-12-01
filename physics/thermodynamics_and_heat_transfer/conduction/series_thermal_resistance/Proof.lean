module

public import physics.thermodynamics_and_heat_transfer.conduction.series_thermal_resistance.Formula

public section

namespace Phybook.series_thermal_resistance

/-- The same heat flows through both layers, and their temperature differences add up. -/
theorem proof : statement := by
  rintro R_total R_1 R_2 ΔT_1 ΔT_2 q ⟨_, h1, h2, h3⟩
  unfold Phybook.thermal_resistance.formula at h1 h2 h3
  unfold formula
  rw [h1, h2, h3, add_div]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (R_total R_1 R_2 ΔT_1 ΔT_2 q : ℝ), assumptions R_total R_1 R_2 ΔT_1 ΔT_2 q := by
  exact ⟨2, 1, 1, 1, 1, 1, by norm_num [assumptions, Phybook.thermal_resistance.formula]⟩

end Phybook.series_thermal_resistance
