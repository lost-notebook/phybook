module

public import physics.materials_and_solid_mechanics.contact.hertz_peak_pressure.Formula

public section

namespace Phybook.hertz_peak_pressure

/-- Add up Hertz's pressure pattern over the round contact. -/
theorem proof : statement := by
  rintro p_max F a ⟨ha, hF⟩
  have ha2 : (0 : ℝ) < a ^ 2 := by positivity
  have hcont : Continuous fun r : ℝ => 1 - r ^ 2 / a ^ 2 := by fun_prop
  have key : ∫ r in (0 : ℝ)..a, Real.sqrt (1 - r ^ 2 / a ^ 2) * r = a ^ 2 / 3 := by
    have hd : ∀ r ∈ Set.Ioo (0 : ℝ) a, HasDerivAt
        (fun r => -(a ^ 2 / 3) * ((1 - r ^ 2 / a ^ 2) * Real.sqrt (1 - r ^ 2 / a ^ 2)))
        (Real.sqrt (1 - r ^ 2 / a ^ 2) * r) r := by
      intro r hr
      have hpos : 0 < 1 - r ^ 2 / a ^ 2 := by
        rw [sub_pos, div_lt_one ha2]
        nlinarith [hr.1, hr.2]
      have h1 : HasDerivAt (fun r : ℝ => 1 - r ^ 2 / a ^ 2) (-(2 * r / a ^ 2)) r := by
        simpa using ((hasDerivAt_pow 2 r).div_const (a ^ 2)).const_sub 1
      have h2 := (h1.mul (h1.sqrt hpos.ne')).const_mul (-(a ^ 2 / 3))
      convert h2 using 1
      have hs := Real.sq_sqrt hpos.le
      have hs0 : Real.sqrt (1 - r ^ 2 / a ^ 2) ≠ 0 := (Real.sqrt_pos.mpr hpos).ne'
      set q := Real.sqrt (1 - r ^ 2 / a ^ 2) with hq
      rw [← hs]
      field_simp
      ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le ha.le
      (by fun_prop) hd (by apply Continuous.intervalIntegrable; fun_prop)]
    have e : a ^ 2 / a ^ 2 = 1 := div_self ha2.ne'
    simp [e]
  have hi : (fun r : ℝ => p_max * Real.sqrt (1 - r ^ 2 / a ^ 2) * (2 * Real.pi * r)) =
      fun r : ℝ => (p_max * (2 * Real.pi)) * (Real.sqrt (1 - r ^ 2 / a ^ 2) * r) := by
    funext r
    ring
  rw [hi, intervalIntegral.integral_const_mul, key] at hF
  unfold formula
  rw [hF]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (p_max F a : ℝ), assumptions p_max F a := by
  exact ⟨1, _, 1, one_pos, rfl⟩

end Phybook.hertz_peak_pressure
