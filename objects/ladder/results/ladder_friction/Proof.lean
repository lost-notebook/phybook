module

public import objects.ladder.results.ladder_friction.Formula

public section

namespace Phybook.ladder_friction

/-- Friction balances the wall's push. Torques about the bottom give the size of that push. -/
theorem proof : statement := by
  rintro f W θ L N_w ⟨hL, hs, hc, h1, h2⟩
  simp only [Phybook.force_equilibrium.formula, Phybook.torque_equilibrium.formula] at *
  simp [Fin.sum_univ_succ] at h1 h2
  have hN : N_w = f := by linarith
  have h3 : 2 * (f * Real.sin θ) = W * Real.cos θ := by
    apply mul_left_cancel₀ hL.ne'
    rw [hN] at h2
    linarith
  unfold formula
  rw [Real.tan_eq_sin_div_cos, eq_div_iff (by positivity)]
  field_simp
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (f W θ L N_w : ℝ), assumptions f W θ L N_w := by
  refine ⟨1, 2, Real.pi / 4, 1, 1, ?_⟩
  have h : (0 : ℝ) < Real.sqrt 2 := Real.sqrt_pos.mpr two_pos
  simp [assumptions, Phybook.force_equilibrium.formula, Phybook.torque_equilibrium.formula,
    Fin.sum_univ_succ, h]

end Phybook.ladder_friction
