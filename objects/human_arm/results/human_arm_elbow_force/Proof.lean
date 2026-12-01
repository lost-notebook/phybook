module

public import objects.human_arm.results.human_arm_elbow_force.Formula

public section

namespace Phybook.human_arm_elbow_force

/-- The vertical forces on the still forearm balance. -/
theorem proof : statement := by
  rintro R_e W_l d_l W_b d_b d_m F_m ⟨_, h1, h2⟩
  simp only [Phybook.muscle_force_at_joint.formula, Phybook.force_equilibrium.formula] at *
  simp [Fin.sum_univ_succ] at h2
  unfold formula
  rw [← h1]
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (R_e W_l d_l W_b d_b d_m F_m : ℝ), assumptions R_e W_l d_l W_b d_b d_m F_m := by
  exact ⟨1, 1, 2, 0, 0, 1, 2, by norm_num [assumptions,
    Phybook.muscle_force_at_joint.formula, Phybook.force_equilibrium.formula, Fin.sum_univ_succ]⟩

end Phybook.human_arm_elbow_force
