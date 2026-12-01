module

public import physics.classical_mechanics.vehicle_dynamics.banked_turn.Formula

public section

namespace Phybook.banked_turn

/-- The normal force holds the car up and turns it. -/
theorem proof : statement := by
  rintro θ v g r m W N F_c ⟨hm, hg, hr, hc, h1, h2, h3, h4⟩
  simp only [Phybook.weight.formula, Phybook.force_equilibrium.formula, Phybook.centripetal_force.formula] at *
  simp [Fin.sum_univ_succ] at h2
  have hN : N * Real.cos θ = m * g := by linarith
  rw [h3] at h4
  have h5 : m * v ^ 2 = N * Real.sin θ * r := by
    rw [← h4]
    field_simp
  unfold formula
  rw [Real.tan_eq_sin_div_cos, div_eq_div_iff hc.ne' (by positivity)]
  apply mul_left_cancel₀ hm.ne'
  linear_combination (-(r * Real.sin θ)) * hN - Real.cos θ * h5

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (θ v g r m W N F_c : ℝ), assumptions θ v g r m W N F_c := by
  exact ⟨0, 0, 1, 1, 1, 1, 1, 0, by norm_num [assumptions, Phybook.weight.formula,
    Phybook.force_equilibrium.formula, Phybook.centripetal_force.formula, Fin.sum_univ_succ]⟩

end Phybook.banked_turn
