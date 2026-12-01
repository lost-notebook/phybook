module

public import physics.classical_mechanics.vehicle_dynamics.rollover_limit.Formula

public section

namespace Phybook.rollover_limit

/-- When the inside wheels are about to lift, the outside wheels carry all the weight. -/
theorem proof : statement := by
  rintro a_y g t h m W N F ⟨hm, hh, h1, h2, h3, h4⟩
  simp only [Phybook.weight.formula, Phybook.force_equilibrium.formula, Phybook.newton_second_law.formula, Phybook.torque_equilibrium.formula] at *
  simp [Fin.sum_univ_succ] at h2 h4
  have hN : N = m * g := by linarith
  rw [hN, h3] at h4
  unfold formula
  rw [eq_div_iff (by positivity)]
  apply mul_left_cancel₀ hm.ne'
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (a_y g t h m W N F : ℝ), assumptions a_y g t h m W N F := by
  exact ⟨1, 1, 2, 1, 1, 1, 1, 1, by norm_num [assumptions, Phybook.weight.formula,
    Phybook.force_equilibrium.formula, Phybook.newton_second_law.formula,
    Phybook.torque_equilibrium.formula, Fin.sum_univ_succ]⟩

end Phybook.rollover_limit
