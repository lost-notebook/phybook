module

public import physics.biophysics.body_mechanics.muscle_force_at_joint.Formula

public section

namespace Phybook.muscle_force_at_joint

/-- The muscle's torque balances the torques from the load and body part. -/
theorem proof : statement := by
  rintro F_m W_l d_l W_b d_b d_m ⟨hd, h⟩
  simp only [Phybook.torque_equilibrium.formula] at *
  simp [Fin.sum_univ_succ] at h
  unfold formula
  rw [eq_div_iff hd.ne']
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (F_m W_l d_l W_b d_b d_m : ℝ), assumptions F_m W_l d_l W_b d_b d_m := by
  exact ⟨1, 1, 1, 0, 0, 1, by norm_num [assumptions, Phybook.torque_equilibrium.formula, Fin.sum_univ_succ]⟩

end Phybook.muscle_force_at_joint
