module

public import objects.car.results.car_stopping_distance.Formula

public section

namespace Phybook.car_stopping_distance

/-- Add the distance before braking to the braking distance. -/
theorem proof : statement := by
  rintro d_total v t_r μ g d_r d_b ⟨_, _, _, h1, h2, h3⟩
  simp only [Phybook.constant_acceleration_position.formula, Phybook.braking_distance.formula] at *
  unfold formula
  rw [h3, h1, h2]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (d_total v t_r μ g d_r d_b : ℝ), assumptions d_total v t_r μ g d_r d_b := by
  exact ⟨0, 0, 1, 1, 1, 0, 0, by norm_num [assumptions, Phybook.constant_acceleration_position.formula, Phybook.braking_distance.formula]⟩

end Phybook.car_stopping_distance
