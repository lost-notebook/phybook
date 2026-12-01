module

public import physics.electromagnetism.circuits.rl_current.Formula

public section

namespace Phybook.rl_current

/-- Multiplying the remaining current by a growing exponential gives a value that never changes. -/
theorem proof : statement := by
  rintro i V_0 R t L cur di vr vl ⟨hR, hL, hd, ho, hn, hk, h0, hi⟩
  have hdi : ∀ s, di s = -(R / L) * (cur s - V_0 / R) := fun s => by
    have e1 := ho s
    have e2 := hn s
    have e3 := hk s
    unfold Phybook.ohms_law.formula at e1
    unfold Phybook.inductance.formula at e2
    unfold Phybook.kirchhoff_voltage_law.formula at e3
    simp [Fin.sum_univ_succ] at e3
    field_simp
    linarith
  have hg : ∀ s, HasDerivAt
      (fun s => (cur s - V_0 / R) * Real.exp (R / L * s)) 0 s := fun s => by
    have hl : HasDerivAt (fun s => R / L * s) (R / L) s := by
      simpa using (hasDerivAt_id s).const_mul (R / L)
    convert ((hd s).sub_const (V_0 / R)).mul hl.exp using 1
    rw [hdi s]
    ring
  have hc := is_const_of_deriv_eq_zero (fun s => (hg s).differentiableAt)
    (fun s => (hg s).deriv) t 0
  simp only [mul_zero, Real.exp_zero, mul_one, h0, zero_sub] at hc
  have hx : -t * R / L = -(R / L * t) := by ring
  have he := Real.exp_ne_zero (R / L * t)
  have h1 : cur t - V_0 / R = -(V_0 / R) * (Real.exp (R / L * t))⁻¹ := by
    rw [← hc, mul_assoc, mul_inv_cancel₀ he, mul_one]
  unfold formula
  rw [hi, hx, Real.exp_neg]
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (i V_0 R t L : ℝ) (cur di vr vl : ℝ → ℝ), assumptions i V_0 R t L cur di vr vl := by
  refine ⟨0, 0, 1, 0, 1, fun _ => 0, fun _ => 0, fun _ => 0, fun _ => 0, one_pos, one_pos,
    fun s => hasDerivAt_const s 0, ?_, ?_, ?_, rfl, rfl⟩ <;> intro s <;>
    simp [Phybook.ohms_law.formula, Phybook.inductance.formula,
      Phybook.kirchhoff_voltage_law.formula, Fin.sum_univ_succ]

end Phybook.rl_current
