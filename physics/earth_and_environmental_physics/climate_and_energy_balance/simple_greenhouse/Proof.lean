module

public import physics.earth_and_environmental_physics.climate_and_energy_balance.simple_greenhouse.Formula

public section

namespace Phybook.simple_greenhouse

/-- The surface receives two equal energy flows, so its fourth power doubles. -/
theorem proof : statement := by
  rintro T_s T_e T_a ⟨hs, he, ha, h⟩
  have h1 : (2 ^ (1 / 4 : ℝ) * T_e) ^ 4 = T_s ^ 4 := by
    have e : ((2 : ℝ) ^ (1 / 4 : ℝ)) ^ 4 = 2 := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]
      norm_num
    rw [mul_pow, e, h, ha]
    ring
  unfold formula
  exact (pow_left_inj₀ hs.le (by positivity) (by norm_num)).mp h1.symm

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (T_s T_e T_a : ℝ), assumptions T_s T_e T_a := by
  refine ⟨2 ^ (1 / 4 : ℝ), 1, 1, by positivity, one_pos, rfl, ?_⟩
  rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]
  norm_num

end Phybook.simple_greenhouse
