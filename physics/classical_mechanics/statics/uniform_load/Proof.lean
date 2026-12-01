module

public import physics.classical_mechanics.statics.uniform_load.Formula

public section

namespace Phybook.uniform_load

/-- Add up the load, then its torque. -/
theorem proof : statement := by
  rintro F w L x_F ⟨hw, hL, h1, h2⟩
  rw [intervalIntegral.integral_const] at h1
  rw [intervalIntegral.integral_const_mul, integral_id] at h2
  have hF : F = w * L := by
    rw [h1]
    simp
    ring
  refine ⟨hF, ?_⟩
  rw [hF] at h2
  apply mul_left_cancel₀ (mul_pos hw hL).ne'
  rw [h2]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (F w L x_F : ℝ), assumptions F w L x_F := by
  refine ⟨1, 1, 1, 1 / 2, one_pos, one_pos, ?_, ?_⟩
  · simp
  · rw [intervalIntegral.integral_const_mul, integral_id]
    norm_num

end Phybook.uniform_load
