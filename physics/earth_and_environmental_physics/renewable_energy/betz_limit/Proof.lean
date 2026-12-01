module

public import physics.earth_and_environmental_physics.renewable_energy.betz_limit.Formula

public section

namespace Phybook.betz_limit

/-- Write the power fraction using one speed ratio, then compare it with its largest value. -/
theorem proof : statement := by
  rintro C_P ρ A v v_w v_d T P P_w x ⟨hρ, hA, hv, hx0, hx1, h1, h2, h3, h4, h5, h6⟩
  simp only [Phybook.mechanical_power.formula, Phybook.wind_power.formula] at *
  have hC : C_P = (1 + x) * (1 - x ^ 2) / 2 := by
    rw [h6, h4, h5, h3, h2, h1]
    field_simp
    ring
  unfold formula
  rw [hC]
  nlinarith [mul_nonneg (sq_nonneg (x - 1 / 3)) (show (0 : ℝ) ≤ x + 5 / 3 by linarith)]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (C_P ρ A v v_w v_d T P P_w x : ℝ), assumptions C_P ρ A v v_w v_d T P P_w x := by
  exact ⟨0, 1, 1, 1, 1, 1, 0, 0, 1 / 2, 1, by norm_num [assumptions,
    Phybook.mechanical_power.formula,
    Phybook.wind_power.formula]⟩

end Phybook.betz_limit
