module

public import physics.classical_mechanics.statics.ideal_pulley.Formula

public section

namespace Phybook.ideal_pulley

/-- The rope tensions together balance the load. -/
theorem proof : statement := by
  rintro F W n ⟨hn, h⟩
  simp only [Phybook.force_equilibrium.formula] at *
  simp [Fin.sum_univ_succ] at h
  unfold formula
  rw [eq_div_iff hn.ne']
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (F W n : ℝ), assumptions F W n := by
  exact ⟨1, 1, 1, by norm_num [assumptions, Phybook.force_equilibrium.formula, Fin.sum_univ_succ]⟩

end Phybook.ideal_pulley
