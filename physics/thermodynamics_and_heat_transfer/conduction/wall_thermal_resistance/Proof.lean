module

public import physics.thermodynamics_and_heat_transfer.conduction.wall_thermal_resistance.Formula

public section

namespace Phybook.wall_thermal_resistance

/-- Divide the temperature difference by Fourier's heat flow. -/
theorem proof : statement := by
  rintro R_t L k A q T_1 T_2 ⟨hL, hk, hA, hT, h1, h2⟩
  unfold Phybook.fourier_conduction.formula at h1
  unfold Phybook.thermal_resistance.formula at h2
  have hd : T_1 - T_2 ≠ 0 := by linarith
  unfold formula
  rw [h2, h1]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (R_t L k A q T_1 T_2 : ℝ), assumptions R_t L k A q T_1 T_2 := by
  exact ⟨1, 1, 1, 1, 1, 2, 1, by norm_num [assumptions, Phybook.fourier_conduction.formula,
    Phybook.thermal_resistance.formula]⟩

end Phybook.wall_thermal_resistance
