module

public import physics.classical_mechanics.statics.truss_joint.Formula

public section

namespace Phybook.truss_joint

/-- The vertical parts of the two forces balance the load. -/
theorem proof : statement := by
  rintro F W θ ⟨hs, h⟩
  simp only [Phybook.force_equilibrium.formula] at *
  simp [Fin.sum_univ_succ] at h
  unfold formula
  rw [eq_div_iff (by positivity)]
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (F W θ : ℝ), assumptions F W θ := by
  refine ⟨1, 2, Real.pi / 2, ?_, ?_⟩
  · rw [Real.sin_pi_div_two]
    exact one_pos
  · norm_num [Phybook.force_equilibrium.formula, Fin.sum_univ_succ]

end Phybook.truss_joint
