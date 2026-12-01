module

public import objects.ball.results.ball_maximum_height.Formula

public section

namespace Phybook.ball_maximum_height

/-- At the top, vertical velocity is zero. -/
theorem proof : statement := by
  rintro h v_y g ⟨hg, _, h1⟩
  unfold Phybook.constant_acceleration_speed.formula at h1
  unfold formula
  rw [eq_div_iff (by positivity)]
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (h v_y g : ℝ), assumptions h v_y g := by
  exact ⟨1, 2, 2, by norm_num [assumptions, Phybook.constant_acceleration_speed.formula]⟩

end Phybook.ball_maximum_height
