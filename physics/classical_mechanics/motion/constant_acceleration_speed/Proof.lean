module

public import physics.classical_mechanics.motion.constant_acceleration_speed.Formula

public section

namespace Phybook.constant_acceleration_speed

/-- Put the velocity and position formulas in, and time cancels out. -/
theorem proof : statement := by
  rintro v v_0 a x x_0 t ⟨h1, h2⟩
  unfold Phybook.constant_acceleration_velocity.formula at h1
  unfold Phybook.constant_acceleration_position.formula at h2
  unfold formula
  rw [h1, h2]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v v_0 a x x_0 t : ℝ), assumptions v v_0 a x x_0 t := by
  exact ⟨1, 1, 0, 1, 0, 1, by norm_num [assumptions,
    Phybook.constant_acceleration_velocity.formula,
    Phybook.constant_acceleration_position.formula]⟩

end Phybook.constant_acceleration_speed
