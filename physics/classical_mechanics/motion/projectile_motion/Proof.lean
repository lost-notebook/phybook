module

public import physics.classical_mechanics.motion.projectile_motion.Formula

public section

namespace Phybook.projectile_motion

/-- The acceleration is zero horizontally and `-g` vertically. -/
theorem proof : statement := by
  rintro x x_0 v_x y y_0 v_y g t ⟨_, _, h1, h2⟩
  unfold Phybook.constant_acceleration_position.formula at h1 h2
  refine ⟨?_, ?_⟩
  · rw [h1]
    ring
  · rw [h2]
    ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (x x_0 v_x y y_0 v_y g t : ℝ), assumptions x x_0 v_x y y_0 v_y g t := by
  exact ⟨1, 0, 1, 0, 0, 1, 2, 1, by norm_num [assumptions,
    Phybook.constant_acceleration_position.formula]⟩

end Phybook.projectile_motion
