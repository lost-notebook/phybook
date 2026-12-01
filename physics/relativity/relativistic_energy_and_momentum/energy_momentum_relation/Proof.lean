module

public import physics.relativity.relativistic_energy_and_momentum.energy_momentum_relation.Formula

public section

namespace Phybook.energy_momentum_relation

/-- Use the definitions, then remove speed using the Lorentz factor. -/
theorem proof : statement := by
  rintro E p c_0 m γ v ⟨hc, hv, hlt, h1, h2, h3⟩
  simp only [Phybook.lorentz_factor.formula, Phybook.relativistic_momentum.formula, Phybook.relativistic_energy.formula] at *
  have hb : 0 < 1 - v ^ 2 / c_0 ^ 2 := by
    rw [sub_pos, div_lt_one (by positivity)]
    nlinarith
  have hg : γ ^ 2 * (1 - v ^ 2 / c_0 ^ 2) = 1 := by
    rw [h1, div_pow, Real.sq_sqrt hb.le, one_pow, one_div_mul_cancel hb.ne']
  have hg2 : γ ^ 2 * (c_0 ^ 2 - v ^ 2) = c_0 ^ 2 := by
    have e : γ ^ 2 * (c_0 ^ 2 - v ^ 2) = γ ^ 2 * (1 - v ^ 2 / c_0 ^ 2) * c_0 ^ 2 := by
      field_simp
    rw [e, hg, one_mul]
  unfold formula
  rw [h3, h2]
  linear_combination m ^ 2 * c_0 ^ 2 * hg2

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (E p c_0 m γ v : ℝ), assumptions E p c_0 m γ v := by
  exact ⟨1, 0, 1, 1, 1, 0, by norm_num [assumptions,
    Phybook.lorentz_factor.formula,
    Phybook.relativistic_momentum.formula,
    Phybook.relativistic_energy.formula]⟩

end Phybook.energy_momentum_relation
