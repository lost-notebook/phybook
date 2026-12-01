module

public import physics.materials_and_solid_mechanics.bending.beam_sag_uniform_load.Formula

public section

namespace Phybook.beam_sag_uniform_load

/-- Work out the moment-area integral over half of the beam. -/
theorem proof : statement := by
  rintro d w L E I ⟨_, hE, hI, h⟩
  have hi : (fun x : ℝ => (w * L * x / 2 - w * x ^ 2 / 2) * x) =
      fun x : ℝ => (w * L / 2) * x ^ 2 - (w / 2) * x ^ 3 := by
    funext x
    ring
  rw [hi, intervalIntegral.integral_sub
    (by apply Continuous.intervalIntegrable; fun_prop)
    (by apply Continuous.intervalIntegrable; fun_prop),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
    integral_pow, integral_pow] at h
  unfold formula
  rw [h]
  field_simp
  norm_num
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (d w L E I : ℝ), assumptions d w L E I := by
  exact ⟨_, 1, 1, 1, 1, one_pos, one_pos, one_pos, rfl⟩

end Phybook.beam_sag_uniform_load
