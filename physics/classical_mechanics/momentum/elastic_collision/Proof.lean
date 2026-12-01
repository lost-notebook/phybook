module

public import physics.classical_mechanics.momentum.elastic_collision.Formula

public section

namespace Phybook.elastic_collision

/-- The two balances show that the objects separate as fast as they came together. -/
theorem proof : statement := by
  rintro u_1 u_2 m_1 m_2 v_1 v_2 p_1i p_2i p_1f p_2f K_1i K_2i K_1f K_2f
    ⟨hm1, hm2, hne, h1, h2, h3, h4, hp, k1, k2, k3, k4, hk⟩
  unfold Phybook.linear_momentum.formula at h1 h2 h3 h4
  unfold Phybook.momentum_conservation.formula at hp
  unfold Phybook.kinetic_energy.formula at k1 k2 k3 k4
  rw [h1, h2, h3, h4] at hp
  rw [k1, k2, k3, k4] at hk
  have h : m_1 * (u_1 - v_1) * (u_1 + v_1 - u_2 - v_2) = 0 := by
    linear_combination -2 * hk + (u_2 + v_2) * hp
  have hr : u_1 + v_1 - u_2 - v_2 = 0 := by
    rcases mul_eq_zero.mp h with h | h
    · exact absurd h (mul_ne_zero hm1.ne' (sub_ne_zero.mpr hne))
    · exact h
  refine ⟨?_, ?_⟩
  · rw [eq_div_iff (by positivity)]
    linear_combination -hp + m_2 * hr
  · rw [eq_div_iff (by positivity)]
    linear_combination -hp - m_1 * hr

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (u_1 u_2 m_1 m_2 v_1 v_2 p_1i p_2i p_1f p_2f K_1i K_2i K_1f K_2f : ℝ), assumptions u_1 u_2 m_1 m_2 v_1 v_2 p_1i p_2i p_1f p_2f K_1i K_2i K_1f K_2f := by
  exact ⟨0, 1, 1, 1, 1, 0, 1, 0, 0, 1, 1 / 2, 0, 0, 1 / 2, by norm_num [assumptions,
    Phybook.linear_momentum.formula, Phybook.momentum_conservation.formula,
    Phybook.kinetic_energy.formula]⟩

end Phybook.elastic_collision
