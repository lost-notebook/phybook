module

public import physics.electromagnetism.circuits.rc_charging.Formula

public section

namespace Phybook.rc_charging

/-- Multiplying the remaining voltage by a growing exponential gives a value that never changes. -/
theorem proof : statement := by
  rintro v V_0 t R C vc dv i vr ⟨hR, hC, hd, hi, ho, hk, h0, hv⟩
  have hRC : R * C ≠ 0 := (mul_pos hR hC).ne'
  have hdv : ∀ s, dv s = -(1 / (R * C)) * (vc s - V_0) := fun s => by
    have e1 := ho s
    have e2 := hk s
    unfold Phybook.ohms_law.formula at e1
    unfold Phybook.kirchhoff_voltage_law.formula at e2
    simp [Fin.sum_univ_succ] at e2
    rw [hi s] at e1
    field_simp
    linarith
  have hg : ∀ s, HasDerivAt
      (fun s => (vc s - V_0) * Real.exp (1 / (R * C) * s)) 0 s := fun s => by
    have hl : HasDerivAt (fun s => 1 / (R * C) * s) (1 / (R * C)) s := by
      simpa using (hasDerivAt_id s).const_mul (1 / (R * C))
    convert ((hd s).sub_const V_0).mul hl.exp using 1
    rw [hdv s]
    ring
  have hc := is_const_of_deriv_eq_zero (fun s => (hg s).differentiableAt)
    (fun s => (hg s).deriv) t 0
  simp only [mul_zero, Real.exp_zero, mul_one, h0] at hc
  have hx : -t / (R * C) = -(1 / (R * C) * t) := by ring
  have he := Real.exp_ne_zero (1 / (R * C) * t)
  have h1 : vc t - V_0 = -V_0 * (Real.exp (1 / (R * C) * t))⁻¹ := by
    rw [← zero_sub, ← hc, mul_assoc, mul_inv_cancel₀ he, mul_one]
  unfold formula
  rw [hv, hx, Real.exp_neg]
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v V_0 t R C : ℝ) (vc dv i vr : ℝ → ℝ), assumptions v V_0 t R C vc dv i vr := by
  refine ⟨0, 0, 0, 1, 1, fun _ => 0, fun _ => 0, fun _ => 0, fun _ => 0, one_pos, one_pos,
    fun s => hasDerivAt_const s 0, ?_, ?_, ?_, rfl, rfl⟩ <;> intro s <;>
    simp [Phybook.ohms_law.formula, Phybook.kirchhoff_voltage_law.formula, Fin.sum_univ_succ]

end Phybook.rc_charging
