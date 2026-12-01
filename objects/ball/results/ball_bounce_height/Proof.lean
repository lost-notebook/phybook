module

public import objects.ball.results.ball_bounce_height.Formula

public section

namespace Phybook.ball_bounce_height

/-- Find the speed before the bounce, then the speed after it, then the new height. -/
theorem proof : statement := by
  rintro h_2 e h_1 g v_1 v_2 ⟨hg, hv, _, h1, h2, h3⟩
  unfold Phybook.constant_acceleration_speed.formula at h1
  unfold Phybook.coefficient_of_restitution.formula at h2
  unfold Phybook.ball_maximum_height.formula at h3
  have h4 : v_2 = e * v_1 := by rw [h2]; field_simp
  have h5 : v_1 ^ 2 = 2 * g * h_1 := by linarith
  unfold formula
  rw [h3, h4, mul_pow, h5]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (h_2 e h_1 g v_1 v_2 : ℝ), assumptions h_2 e h_1 g v_1 v_2 := by
  exact ⟨1, 1, 1, 2, 2, 2, by norm_num [assumptions,
    Phybook.constant_acceleration_speed.formula, Phybook.coefficient_of_restitution.formula,
    Phybook.ball_maximum_height.formula]⟩

end Phybook.ball_bounce_height
