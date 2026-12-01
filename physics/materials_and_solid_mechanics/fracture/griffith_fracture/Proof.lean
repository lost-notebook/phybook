module

public import physics.materials_and_solid_mechanics.fracture.griffith_fracture.Formula

public section

namespace Phybook.griffith_fracture

/-- At the critical stress, the energy released balances the energy needed to make new surfaces. -/
theorem proof : statement := by
  rintro σ_f E γ_s a ⟨hE, hγ, ha, hσ, h⟩
  have hπ := Real.pi_pos
  have hd : HasDerivAt (fun s => 4 * γ_s * s - Real.pi * σ_f ^ 2 / E * s ^ 2)
      (4 * γ_s - Real.pi * σ_f ^ 2 / E * (2 * a)) a := by
    have h1 : HasDerivAt (fun s : ℝ => 4 * γ_s * s) (4 * γ_s) a := by
      simpa using (hasDerivAt_id a).const_mul (4 * γ_s)
    have h2 : HasDerivAt (fun s : ℝ => Real.pi * σ_f ^ 2 / E * s ^ 2)
        (Real.pi * σ_f ^ 2 / E * (2 * a)) a := by
      simpa using (hasDerivAt_pow 2 a).const_mul (Real.pi * σ_f ^ 2 / E)
    exact h1.sub h2
  have e := h.unique hd
  have e2 : 2 * E * γ_s / (Real.pi * a) = σ_f ^ 2 := by
    rw [div_eq_iff (by positivity)]
    field_simp at e
    linarith
  unfold formula
  rw [e2, Real.sqrt_sq hσ]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (σ_f E γ_s a : ℝ), assumptions σ_f E γ_s a := by
  refine ⟨1, Real.pi, 1 / 2, 1, Real.pi_pos, by norm_num, one_pos, zero_le_one, ?_⟩
  have h1 : HasDerivAt (fun s : ℝ => 4 * (1 / 2 : ℝ) * s) (4 * (1 / 2 : ℝ)) 1 := by
    simpa using (hasDerivAt_id (1 : ℝ)).const_mul (4 * (1 / 2 : ℝ))
  have h2 : HasDerivAt (fun s : ℝ => Real.pi * 1 ^ 2 / Real.pi * s ^ 2)
      (Real.pi * 1 ^ 2 / Real.pi * (2 * 1)) 1 := by
    convert (hasDerivAt_pow 2 (1 : ℝ)).const_mul (Real.pi * 1 ^ 2 / Real.pi) using 1
    norm_num
  convert h1.sub h2 using 1
  have hp := Real.pi_ne_zero
  field_simp
  norm_num

end Phybook.griffith_fracture
