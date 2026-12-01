module

public import physics.classical_mechanics.rotational_motion.disk_moment_of_inertia.Formula

public section

namespace Phybook.disk_moment_of_inertia

/-- Add up the thin rings that make up the disk. -/
theorem proof : statement := by
  rintro I M R σ ⟨_, _, hM, hI⟩
  have h : (fun r : ℝ => r ^ 2 * (σ * (2 * Real.pi * r))) =
      fun r : ℝ => (2 * Real.pi * σ) * r ^ 3 := by
    funext r
    ring
  unfold formula
  rw [hI, hM, h, intervalIntegral.integral_const_mul, integral_pow]
  norm_num
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (I M R σ : ℝ), assumptions I M R σ := by
  exact ⟨_, _, 1, 1, one_pos, one_pos, rfl, rfl⟩

end Phybook.disk_moment_of_inertia
