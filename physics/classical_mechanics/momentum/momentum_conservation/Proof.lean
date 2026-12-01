module

public import physics.classical_mechanics.momentum.momentum_conservation.Formula

public section

namespace Phybook.momentum_conservation

/-- The two impulses are equal and opposite, so the changes in momentum cancel. -/
theorem proof : statement := by
  rintro p_1i p_2i p_1f p_2f F_12 F_21 J_1 J_2 Δt ⟨_, h1, h2, h3, h4, h5⟩
  unfold Phybook.newton_third_law.formula at h1
  unfold Phybook.impulse.formula at h2 h3
  unfold Phybook.impulse_momentum_theorem.formula at h4 h5
  unfold formula
  rw [h1] at h2
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (p_1i p_2i p_1f p_2f F_12 F_21 J_1 J_2 Δt : ℝ), assumptions p_1i p_2i p_1f p_2f F_12 F_21 J_1 J_2 Δt := by
  exact ⟨1, 0, 0, 1, 1, -1, -1, 1, 1, by norm_num [assumptions,
    Phybook.newton_third_law.formula, Phybook.impulse.formula,
    Phybook.impulse_momentum_theorem.formula]⟩

end Phybook.momentum_conservation
