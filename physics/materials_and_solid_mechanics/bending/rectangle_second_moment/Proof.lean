module

public import physics.materials_and_solid_mechanics.bending.rectangle_second_moment.Formula

public section

namespace Phybook.rectangle_second_moment

/-- Add up the thin strips that make up the rectangle. -/
theorem proof : statement := by
  rintro I b h ⟨_, _, hI⟩
  rw [intervalIntegral.integral_mul_const, integral_pow] at hI
  unfold formula
  rw [hI]
  norm_num
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (I b h : ℝ), assumptions I b h := by
  exact ⟨_, 1, 1, one_pos, one_pos, rfl⟩

end Phybook.rectangle_second_moment
