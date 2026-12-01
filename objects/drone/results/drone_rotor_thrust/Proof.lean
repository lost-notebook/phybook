module

public import objects.drone.results.drone_rotor_thrust.Formula

public section

namespace Phybook.drone_rotor_thrust

/-- Four equal thrusts balance the weight. -/
theorem proof : statement := by
  rintro T_r W h
  unfold assumptions at h
  simp only [Phybook.force_equilibrium.formula] at *
  simp [Fin.sum_univ_succ] at h
  unfold formula
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (T_r W : ℝ), assumptions T_r W := by
  exact ⟨1, 4, by norm_num [assumptions, Phybook.force_equilibrium.formula, Fin.sum_univ_succ]⟩

end Phybook.drone_rotor_thrust
