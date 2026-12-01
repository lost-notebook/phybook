module

public import physics.earth_and_environmental_physics.climate_and_energy_balance.planet_temperature.Formula

public section

namespace Phybook.planet_temperature

/-- Absorbed sunlight equals heat radiated by the whole planet. -/
theorem proof : statement := by
  rintro T_e S_0 a σ R P ⟨hR, hσ, hT, h1, h2⟩
  simp only [Phybook.stefan_boltzmann_law.formula] at *
  have hπ := Real.pi_pos
  have h3 : S_0 * (1 - a) = 4 * σ * T_e ^ 4 := by
    have hA : Real.pi * R ^ 2 ≠ 0 := by positivity
    apply mul_right_cancel₀ hA
    rw [← h1, h2]
    ring
  have h4 : S_0 * (1 - a) / (4 * σ) = T_e ^ (4 : ℝ) := by
    rw [h3]
    norm_cast
    field_simp
  unfold formula
  rw [h4, ← Real.rpow_mul hT.le]
  norm_num

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (T_e S_0 a σ R P : ℝ), assumptions T_e S_0 a σ R P := by
  refine ⟨1, 4, 0, 1, 1, _, one_pos, one_pos, one_pos, rfl, ?_⟩
  rw [Phybook.stefan_boltzmann_law.formula]
  ring

end Phybook.planet_temperature
