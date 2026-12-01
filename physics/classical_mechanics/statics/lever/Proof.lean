module

public import physics.classical_mechanics.statics.lever.Formula

public section

namespace Phybook.lever

/-- The two torques balance. -/
theorem proof : statement := by
  rintro F_e d_e F_l d_l ⟨_, _, h⟩
  simp only [Phybook.torque_equilibrium.formula] at *
  simp [Fin.sum_univ_succ] at h
  unfold formula
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (F_e d_e F_l d_l : ℝ), assumptions F_e d_e F_l d_l := by
  exact ⟨1, 1, 1, 1, by norm_num [assumptions, Phybook.torque_equilibrium.formula, Fin.sum_univ_succ]⟩

end Phybook.lever
