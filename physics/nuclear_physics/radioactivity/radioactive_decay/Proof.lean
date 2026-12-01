module

public import physics.nuclear_physics.radioactivity.radioactive_decay.Formula

public section

namespace Phybook.radioactive_decay

/-- Multiplying by a growing exponential gives a value that never changes. -/
theorem proof : statement := by
  rintro N N_0 lam t k y ⟨hk, hd, h0, hq⟩
  have hg : ∀ s, HasDerivAt (fun s => y s * Real.exp (k * s)) 0 s := fun s => by
    have hl : HasDerivAt (fun s => k * s) k s := by
      simpa using (hasDerivAt_id s).const_mul k
    convert (hd s).mul hl.exp using 1
    ring
  have hc := is_const_of_deriv_eq_zero (fun s => (hg s).differentiableAt)
    (fun s => (hg s).deriv) t 0
  simp only [mul_zero, Real.exp_zero, mul_one] at hc
  have hx : -lam * t = -(k * t) := by
    rw [hk]
    ring
  unfold formula
  rw [hq, hx, Real.exp_neg, ← h0, ← hc]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (N N_0 lam t k : ℝ) (y : ℝ → ℝ), assumptions N N_0 lam t k y := by
  refine ⟨0, 0, 0, 0, 0, fun _ => 0, rfl, fun s => ?_, rfl, rfl⟩
  simpa using hasDerivAt_const s (0 : ℝ)

end Phybook.radioactive_decay
