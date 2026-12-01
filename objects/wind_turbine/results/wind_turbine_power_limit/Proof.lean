module

public import objects.wind_turbine.results.wind_turbine_power_limit.Formula

public section

namespace Phybook.wind_turbine_power_limit

/-- Multiply the wind's power by the largest possible fraction. -/
theorem proof : statement := by
  rintro P ρ A v P_w C_P ⟨hP, h1, h2, h3⟩
  simp only [Phybook.wind_power.formula, Phybook.betz_limit.formula] at *
  unfold formula
  rw [h3]
  have h4 := mul_le_mul_of_nonneg_right h2 hP.le
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (P ρ A v P_w C_P : ℝ), assumptions P ρ A v P_w C_P := by
  exact ⟨0, 1, 1, 1, 1 / 2, 0, by norm_num [assumptions,
    Phybook.wind_power.formula,
    Phybook.betz_limit.formula]⟩

end Phybook.wind_turbine_power_limit
