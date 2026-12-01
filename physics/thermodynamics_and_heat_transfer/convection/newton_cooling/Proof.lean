module

public import physics.thermodynamics_and_heat_transfer.convection.newton_cooling.Formula

public section

namespace Phybook.newton_cooling

/-- Multiplying the temperature difference by a growing exponential gives a value that never changes. -/
theorem proof : statement := by
  rintro T T_f T_0 t h A m c temp dtemp q ⟨_, _, hm, hc, hd, he, hq, h0, hT⟩
  have hmc : m * c ≠ 0 := (mul_pos hm hc).ne'
  have hk : ∀ s, dtemp s = -(h * A / (m * c)) * (temp s - T_f) := fun s => by
    have e1 := he s
    have e2 := hq s
    unfold Phybook.newton_convection.formula at e2
    rw [e2] at e1
    field_simp
    linarith
  have hg : ∀ s, HasDerivAt
      (fun s => (temp s - T_f) * Real.exp (h * A / (m * c) * s)) 0 s := fun s => by
    have hl : HasDerivAt (fun s => h * A / (m * c) * s) (h * A / (m * c)) s := by
      simpa using (hasDerivAt_id s).const_mul (h * A / (m * c))
    convert ((hd s).sub_const T_f).mul hl.exp using 1
    rw [hk s]
    ring
  have hcst := is_const_of_deriv_eq_zero (fun s => (hg s).differentiableAt)
    (fun s => (hg s).deriv) t 0
  simp only [mul_zero, Real.exp_zero, mul_one] at hcst
  have hx : -t * h * A / (m * c) = -(h * A / (m * c) * t) := by ring
  unfold formula
  rw [hT, hx, Real.exp_neg, ← h0, ← hcst]
  field_simp
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (T T_f T_0 t h A m c : ℝ) (temp dtemp q : ℝ → ℝ), assumptions T T_f T_0 t h A m c temp dtemp q := by
  refine ⟨0, 0, 0, 0, 1, 1, 1, 1, fun _ => 0, fun _ => 0, fun _ => 0, one_pos, one_pos,
    one_pos, one_pos, fun s => hasDerivAt_const s 0, ?_, ?_, rfl, rfl⟩ <;> intro s <;>
    simp [Phybook.newton_convection.formula]

end Phybook.newton_cooling
