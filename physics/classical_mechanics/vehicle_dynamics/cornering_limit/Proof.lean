module

public import physics.classical_mechanics.vehicle_dynamics.cornering_limit.Formula

public section

namespace Phybook.cornering_limit

/-- The largest friction force provides the centripetal force. -/
theorem proof : statement := by
  rintro v_max μ_s g r m W F ⟨hm, hr, hv, h1, h2, h3⟩
  simp only [Phybook.weight.formula, Phybook.static_friction_limit.formula, Phybook.centripetal_force.formula] at *
  have h4 : μ_s * (m * g) * r = m * v_max ^ 2 := by
    rw [← h1, ← h2, h3]
    field_simp
  have h : μ_s * g * r = v_max ^ 2 := by
    apply mul_left_cancel₀ hm.ne'
    linarith
  unfold formula
  rw [h, Real.sqrt_sq hv]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v_max μ_s g r m W F : ℝ), assumptions v_max μ_s g r m W F := by
  exact ⟨1, 1, 1, 1, 1, 1, 1, by norm_num [assumptions, Phybook.weight.formula, Phybook.static_friction_limit.formula, Phybook.centripetal_force.formula]⟩

end Phybook.cornering_limit
