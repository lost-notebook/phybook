module

public import physics.optics.optical_fibres.fibre_numerical_aperture.Formula

public section

namespace Phybook.fibre_numerical_aperture

/-- Use the critical angle inside the fibre, then Snell's law at its end. -/
theorem proof : statement := by
  rintro NA n_1 n_2 θ_a θ_r θ_c ⟨h2, hlt, hNA, h1, hr, hs, hc⟩
  simp only [Phybook.snells_law.formula, Phybook.critical_angle.formula] at *
  have hn : 0 < n_1 := h2.trans hlt
  rw [hr, Real.sin_pi_div_two_sub, one_mul, ← h1] at hs
  have hq : n_1 ^ 2 - n_2 ^ 2 = NA ^ 2 := by
    have hs2 := Real.sin_sq_add_cos_sq θ_c
    have hn2 : n_2 = n_1 * Real.sin θ_c := by
      rw [hc]
      field_simp
    rw [hs, hn2]
    linear_combination -(n_1 ^ 2) * hs2
  unfold formula
  rw [hq, Real.sqrt_sq hNA]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (NA n_1 n_2 θ_a θ_r θ_c : ℝ), assumptions NA n_1 n_2 θ_a θ_r θ_c := by
  refine ⟨3 / 5, 1, 4 / 5, Real.arcsin (3 / 5), Real.pi / 2 - Real.arcsin (4 / 5),
    Real.arcsin (4 / 5), by norm_num, by norm_num, by norm_num, ?_, rfl, ?_, ?_⟩
  · rw [Real.sin_arcsin (by norm_num) (by norm_num)]
  · rw [Phybook.snells_law.formula, Real.sin_pi_div_two_sub, Real.cos_arcsin,
      Real.sin_arcsin (by norm_num) (by norm_num),
      show (1 : ℝ) - (4 / 5) ^ 2 = (3 / 5) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [Phybook.critical_angle.formula, Real.sin_arcsin (by norm_num) (by norm_num)]
    norm_num

end Phybook.fibre_numerical_aperture
