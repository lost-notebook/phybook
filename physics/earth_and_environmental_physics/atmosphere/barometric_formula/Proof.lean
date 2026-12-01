module

public import physics.earth_and_environmental_physics.atmosphere.barometric_formula.Formula

public section

namespace Phybook.barometric_formula

/-- Multiplying pressure by a growing exponential gives a value that never changes. -/
theorem proof : statement := by
  rintro p p_0 M g h R T k y ρ ⟨_, _, hk, hd', hρ, h0, hp⟩
  have hd : ∀ s, HasDerivAt y (-(k * y s)) s := fun s => by
    have e : -(ρ s * g) = -(k * y s) := by
      rw [hρ s, hk]
      ring
    rw [← e]
    exact hd' s
  have hg : ∀ s, HasDerivAt (fun s => y s * Real.exp (k * s)) 0 s := fun s => by
    have hl : HasDerivAt (fun s => k * s) k s := by
      simpa using (hasDerivAt_id s).const_mul k
    convert (hd s).mul hl.exp using 1
    ring
  have hc := is_const_of_deriv_eq_zero (fun s => (hg s).differentiableAt)
    (fun s => (hg s).deriv) h 0
  simp only [mul_zero, Real.exp_zero, mul_one] at hc
  have hx : -M * g * h / (R * T) = -(k * h) := by
    rw [hk]
    ring
  unfold formula
  rw [hp, hx, Real.exp_neg, ← h0, ← hc]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (p p_0 M g h R T k : ℝ) (y ρ : ℝ → ℝ), assumptions p p_0 M g h R T k y ρ := by
  refine ⟨0, 0, 0, 0, 0, 1, 1, 0, fun _ => 0, fun _ => 0, one_pos, one_pos, by norm_num,
    fun s => ?_, fun s => by norm_num, rfl, rfl⟩
  simpa using hasDerivAt_const s (0 : ℝ)

end Phybook.barometric_formula
