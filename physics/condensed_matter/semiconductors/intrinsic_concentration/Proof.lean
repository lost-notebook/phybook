module

public import physics.condensed_matter.semiconductors.intrinsic_concentration.Formula

public section

namespace Phybook.intrinsic_concentration

/-- Use equal numbers of electrons and holes, then take the square root. -/
theorem proof : statement := by
  rintro n_i N_c N_v E_g k_B T ⟨hn, hc, hv, _, _, h⟩
  simp only [Phybook.mass_action.formula] at *
  have he : Real.exp (-E_g / (k_B * T)) = Real.exp (-E_g / (2 * k_B * T)) ^ 2 := by
    rw [← Real.exp_nat_mul]
    congr 1
    push_cast
    ring
  have hs : (Real.sqrt (N_c * N_v) * Real.exp (-E_g / (2 * k_B * T))) ^ 2 = n_i ^ 2 := by
    rw [mul_pow, Real.sq_sqrt (by positivity), ← he]
    linarith
  unfold formula
  exact (pow_left_inj₀ hn.le (by positivity) two_ne_zero).mp hs.symm

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (n_i N_c N_v E_g k_B T : ℝ), assumptions n_i N_c N_v E_g k_B T := by
  exact ⟨1, 1, 1, 0, 1, 1, by norm_num [assumptions,
    Phybook.mass_action.formula]⟩

end Phybook.intrinsic_concentration
