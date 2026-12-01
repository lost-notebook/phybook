module

public import physics.classical_mechanics.vehicle_dynamics.weight_transfer.Formula

public section

namespace Phybook.weight_transfer

/-- Compare the torque balance about the centre of mass with and without braking. -/
theorem proof : statement := by
  rintro ΔN m a_b h L F W l_f l_r N_f N_r N_f0 ⟨hL, _, hs, h1, h2, h3, h4, h5⟩
  simp only [Phybook.newton_second_law.formula, Phybook.force_equilibrium.formula, Phybook.torque_equilibrium.formula] at *
  simp [Fin.sum_univ_succ] at h2 h3 h4
  unfold formula
  rw [eq_div_iff hL.ne', h5, hs, ← h1]
  linear_combination h3 - h4 + l_r * h2

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (ΔN m a_b h L F W l_f l_r N_f N_r N_f0 : ℝ), assumptions ΔN m a_b h L F W l_f l_r N_f N_r N_f0 := by
  exact ⟨0, 1, 0, 1, 2, 0, 2, 1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.newton_second_law.formula, Phybook.force_equilibrium.formula,
    Phybook.torque_equilibrium.formula, Fin.sum_univ_succ]⟩

end Phybook.weight_transfer
