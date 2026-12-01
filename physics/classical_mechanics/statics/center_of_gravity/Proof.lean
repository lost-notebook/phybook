module

public import physics.classical_mechanics.statics.center_of_gravity.Formula

public section

namespace Phybook.center_of_gravity

/-- The strength of gravity is the same for both parts, so it cancels. -/
theorem proof : statement := by
  rintro x_cg x_cm m_1 x_1 m_2 x_2 g W_1 W_2 ⟨h1, h2, hg, e1, e2, e3, e4⟩
  simp only [Phybook.weight.formula, Phybook.center_of_mass.formula] at *
  unfold formula
  rw [e4, eq_div_iff (by positivity)]
  apply mul_left_cancel₀ hg.ne'
  rw [e1, e2] at e3
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (x_cg x_cm m_1 x_1 m_2 x_2 g W_1 W_2 : ℝ), assumptions x_cg x_cm m_1 x_1 m_2 x_2 g W_1 W_2 := by
  exact ⟨0, 0, 1, 0, 1, 0, 1, 1, 1, by norm_num [assumptions, Phybook.weight.formula, Phybook.center_of_mass.formula]⟩

end Phybook.center_of_gravity
