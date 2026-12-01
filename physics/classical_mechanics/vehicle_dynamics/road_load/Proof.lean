module

public import physics.classical_mechanics.vehicle_dynamics.road_load.Formula

public section

namespace Phybook.road_load

/-- At a steady speed, the forces along the road balance. -/
theorem proof : statement := by
  rintro F F_d F_rr W_par h
  unfold assumptions at h
  simp only [Phybook.force_equilibrium.formula] at *
  simp [Fin.sum_univ_succ] at h
  unfold formula
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (F F_d F_rr W_par : ℝ), assumptions F F_d F_rr W_par := by
  exact ⟨0, 0, 0, 0, by norm_num [assumptions, Phybook.force_equilibrium.formula, Fin.sum_univ_succ]⟩

end Phybook.road_load
