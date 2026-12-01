module

public import physics.earth_and_environmental_physics.weather.clausius_clapeyron.Formula

public section

namespace Phybook.clausius_clapeyron

/-- Solve the equation using one divided by temperature. -/
theorem proof : statement := by
  rintro e_2 e_1 L_m R T_1 T_2 k z y ⟨_, _, _, hk, hz, hy, h1, h2⟩
  have hd : ∀ s, HasDerivAt y (-(k * y s)) s := fun s => by
    rw [hy]
    exact (hz (1 / T_1 + s)).comp_const_add (1 / T_1) s
  have hg : ∀ s, HasDerivAt (fun s => y s * Real.exp (k * s)) 0 s := fun s => by
    have hl : HasDerivAt (fun s => k * s) k s := by
      simpa using (hasDerivAt_id s).const_mul k
    convert (hd s).mul hl.exp using 1
    ring
  have hc := is_const_of_deriv_eq_zero (fun s => (hg s).differentiableAt)
    (fun s => (hg s).deriv) (1 / T_2 - 1 / T_1) 0
  simp only [mul_zero, Real.exp_zero, mul_one] at hc
  have y0 : y 0 = e_1 := by
    rw [hy, h1]
    simp
  have y1 : y (1 / T_2 - 1 / T_1) = e_2 := by
    rw [hy, h2]
    simp
  rw [y0, y1] at hc
  have hx : L_m / R * (1 / T_1 - 1 / T_2) = -(k * (1 / T_2 - 1 / T_1)) := by
    rw [hk]
    ring
  unfold formula
  rw [hx, Real.exp_neg, ← hc]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (e_2 e_1 L_m R T_1 T_2 k : ℝ) (z y : ℝ → ℝ), assumptions e_2 e_1 L_m R T_1 T_2 k z y := by
  refine ⟨0, 0, 0, 1, 1, 1, 0, fun _ => 0, _, one_pos, one_pos, one_pos, by norm_num,
    fun s => ?_, rfl, rfl, rfl⟩
  simpa using hasDerivAt_const s (0 : ℝ)

end Phybook.clausius_clapeyron
