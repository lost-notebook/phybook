module

public import physics.biophysics.body_mechanics.walking_speed_limit.Formula

public section

namespace Phybook.walking_speed_limit

/-- At the limit, weight alone provides the centripetal force. -/
theorem proof : statement := by
  rintro v_w g L m W ⟨hm, hL, hv, h1, h2⟩
  simp only [Phybook.weight.formula, Phybook.centripetal_force.formula] at *
  have h3 : m * g * L = m * v_w ^ 2 := by
    rw [← h1, h2]
    field_simp
  have h : g * L = v_w ^ 2 := by
    apply mul_left_cancel₀ hm.ne'
    linarith
  unfold formula
  rw [h, Real.sqrt_sq hv]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v_w g L m W : ℝ), assumptions v_w g L m W := by
  exact ⟨1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.weight.formula,
    Phybook.centripetal_force.formula]⟩

end Phybook.walking_speed_limit
