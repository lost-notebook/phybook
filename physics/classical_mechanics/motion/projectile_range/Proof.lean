module

public import physics.classical_mechanics.motion.projectile_range.Formula

public section

namespace Phybook.projectile_range

/-- Find the landing time from the vertical motion, then use it for the horizontal motion. -/
theorem proof : statement := by
  rintro R v_0 θ g t ⟨hg, ht, h1, h2⟩
  have h : t * (v_0 * Real.sin θ - g * t / 2) = 0 := by linear_combination -h2
  have hs : g * t = 2 * (v_0 * Real.sin θ) := by
    rcases mul_eq_zero.mp h with h | h
    · exact absurd h ht.ne'
    · linarith
  unfold formula
  rw [eq_div_iff hg.ne', Real.sin_two_mul, h1]
  linear_combination v_0 * Real.cos θ * hs

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (R v_0 θ g t : ℝ), assumptions R v_0 θ g t := by
  refine ⟨1, Real.sqrt 2, Real.pi / 4, 2, 1, by norm_num, by norm_num, ?_, ?_⟩
  · rw [Real.cos_pi_div_four]
    nlinarith [Real.mul_self_sqrt (show (0 : ℝ) ≤ 2 by norm_num)]
  · rw [Real.sin_pi_div_four]
    nlinarith [Real.mul_self_sqrt (show (0 : ℝ) ≤ 2 by norm_num)]

end Phybook.projectile_range
