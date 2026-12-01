module

public import physics.relativity.spacetime.spacetime_interval.Formula

public section

namespace Phybook.spacetime_interval

/-- Use the Lorentz transformation, then simplify the Lorentz factor. -/
theorem proof : statement := by
  rintro c_0 t x t_p x_p γ v ⟨hc, hv, h1, ⟨h2, h3⟩⟩
  simp only [Phybook.lorentz_factor.formula] at *
  have hvc : v ^ 2 < c_0 ^ 2 := by
    rw [← sq_abs v]
    exact pow_lt_pow_left₀ hv (abs_nonneg v) two_ne_zero
  have hb : 0 < 1 - v ^ 2 / c_0 ^ 2 := by
    rw [sub_pos, div_lt_one (by positivity)]
    exact hvc
  have hg : γ ^ 2 * (1 - v ^ 2 / c_0 ^ 2) = 1 := by
    rw [h1, div_pow, Real.sq_sqrt hb.le]
    field_simp
  have e : c_0 ^ 2 * t ^ 2 - x ^ 2 =
      γ ^ 2 * (1 - v ^ 2 / c_0 ^ 2) * (c_0 ^ 2 * t_p ^ 2 - x_p ^ 2) := by
    rw [h2, h3]
    field_simp
    ring
  unfold formula
  rw [e, hg, one_mul]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (c_0 t x t_p x_p γ v : ℝ), assumptions c_0 t x t_p x_p γ v := by
  exact ⟨1, 0, 0, 0, 0, 1, 0, by norm_num [assumptions,
    Phybook.lorentz_factor.formula,
    Phybook.lorentz_transformation.formula]⟩

end Phybook.spacetime_interval
