module

public import physics.classical_mechanics.momentum.inelastic_collision.Formula

public section

namespace Phybook.inelastic_collision

/-- Both objects have the same final velocity, so solve the momentum balance for it. -/
theorem proof : statement := by
  rintro v_f m_1 v_1 m_2 v_2 p_1i p_2i p_1f p_2f ⟨hm1, hm2, h1, h2, h3, h4, h5⟩
  unfold Phybook.linear_momentum.formula at h1 h2 h3 h4
  unfold Phybook.momentum_conservation.formula at h5
  unfold formula
  rw [eq_div_iff (by positivity)]
  rw [h1, h2, h3, h4] at h5
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v_f m_1 v_1 m_2 v_2 p_1i p_2i p_1f p_2f : ℝ), assumptions v_f m_1 v_1 m_2 v_2 p_1i p_2i p_1f p_2f := by
  exact ⟨1, 1, 2, 1, 0, 2, 0, 1, 1, by norm_num [assumptions, Phybook.linear_momentum.formula,
    Phybook.momentum_conservation.formula]⟩

end Phybook.inelastic_collision
