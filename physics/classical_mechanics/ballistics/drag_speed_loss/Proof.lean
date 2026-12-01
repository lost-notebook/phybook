module

public import physics.classical_mechanics.ballistics.drag_speed_loss.Formula

public section

namespace Phybook.drag_speed_loss

/-- Multiplying speed by a growing exponential gives a value that never changes. -/
theorem proof : statement := by
  rintro v v_0 ρ x B k y ⟨_, hk, hd, h0, hv⟩
  have hg : ∀ s, HasDerivAt (fun s => y s * Real.exp (k * s)) 0 s := fun s => by
    have hl : HasDerivAt (fun s => k * s) k s := by
      simpa using (hasDerivAt_id s).const_mul k
    convert (hd s).mul hl.exp using 1
    ring
  have hc := is_const_of_deriv_eq_zero (fun s => (hg s).differentiableAt)
    (fun s => (hg s).deriv) x 0
  simp only [mul_zero, Real.exp_zero, mul_one] at hc
  have hx : -ρ * x / (2 * B) = -(k * x) := by
    rw [hk]
    ring
  unfold formula
  rw [hv, hx, Real.exp_neg, ← h0, ← hc]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v v_0 ρ x B k : ℝ) (y : ℝ → ℝ), assumptions v v_0 ρ x B k y := by
  refine ⟨0, 0, 0, 0, 1, 0, fun _ => 0, one_pos, by norm_num, fun s => ?_, rfl, rfl⟩
  simpa using hasDerivAt_const s (0 : ℝ)

end Phybook.drag_speed_loss
