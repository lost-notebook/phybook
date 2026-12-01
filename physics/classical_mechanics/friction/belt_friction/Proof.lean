module

public import physics.classical_mechanics.friction.belt_friction.Formula

public section

namespace Phybook.belt_friction

/-- Dividing the tension by the expected growth gives a value that never changes. -/
theorem proof : statement := by
  rintro T_2 T_1 μ φ T ⟨_, _, _, hd, h0, h2⟩
  have hg : ∀ s, HasDerivAt (fun s => T s * Real.exp (-μ * s)) 0 s := fun s => by
    have hl : HasDerivAt (fun s => -μ * s) (-μ) s := by
      simpa using (hasDerivAt_id s).const_mul (-μ)
    convert (hd s).mul hl.exp using 1
    ring
  have hc := is_const_of_deriv_eq_zero (fun s => (hg s).differentiableAt)
    (fun s => (hg s).deriv) φ 0
  simp only [mul_zero, Real.exp_zero, mul_one, h0] at hc
  unfold formula
  rw [h2, ← hc, mul_assoc, ← Real.exp_add]
  simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (T_2 T_1 μ φ : ℝ) (T : ℝ → ℝ), assumptions T_2 T_1 μ φ T := by
  refine ⟨1, 1, 0, 0, fun _ => 1, one_pos, le_rfl, le_rfl, fun s => ?_, rfl, rfl⟩
  simpa using hasDerivAt_const s (1 : ℝ)

end Phybook.belt_friction
