module

public import physics.classical_mechanics.vehicle_dynamics.braking_distance.Formula

public section

namespace Phybook.braking_distance

/-- Friction gives a constant acceleration, so use the link between speed and distance. -/
theorem proof : statement := by
  rintro d v μ g m W f a ⟨hm, hμ, hg, h1, h2, h3, h4⟩
  simp only [Phybook.weight.formula, Phybook.newton_second_law.formula, Phybook.constant_acceleration_speed.formula] at *
  have ha : a = -(μ * g) := by
    apply mul_left_cancel₀ hm.ne'
    rw [← h3, h2, h1]
    ring
  rw [ha] at h4
  unfold formula
  rw [eq_div_iff (by positivity)]
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (d v μ g m W f a : ℝ), assumptions d v μ g m W f a := by
  exact ⟨1 / 2, 1, 1, 1, 1, 1, 1, -1, by norm_num [assumptions, Phybook.weight.formula, Phybook.newton_second_law.formula, Phybook.constant_acceleration_speed.formula]⟩

end Phybook.braking_distance
