module

public import physics.condensed_matter.semiconductors.built_in_voltage.Formula

public section

namespace Phybook.built_in_voltage

/-- Compare electron concentrations on both sides, then take the natural logarithm. -/
theorem proof : statement := by
  rintro V_bi k_B T q N_A N_D n_i ⟨hk, hT, hq, hA, hD, hi, h⟩
  have e : N_A * N_D / n_i ^ 2 = Real.exp (q * V_bi / (k_B * T)) := by
    rw [div_eq_iff (by positivity)]
    nth_rewrite 1 [h]
    field_simp
  unfold formula
  rw [e, Real.log_exp]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (V_bi k_B T q N_A N_D n_i : ℝ), assumptions V_bi k_B T q N_A N_D n_i := by
  exact ⟨0, 1, 1, 1, 1, 1, 1, by norm_num [assumptions]⟩

end Phybook.built_in_voltage
