module

public import physics.materials_and_solid_mechanics.bending.beam_sag_point_load.Formula

public section

namespace Phybook.beam_sag_point_load

/-- Work out the moment-area integral over half of the beam. -/
theorem proof : statement := by
  rintro d F L E I ⟨_, hE, hI, h⟩
  have hi : (fun x : ℝ => F * x / 2 * x) = fun x : ℝ => (F / 2) * x ^ 2 := by
    funext x
    ring
  rw [hi, intervalIntegral.integral_const_mul, integral_pow] at h
  unfold formula
  rw [h]
  field_simp
  norm_num
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (d F L E I : ℝ), assumptions d F L E I := by
  exact ⟨_, 1, 1, 1, 1, one_pos, one_pos, one_pos, rfl⟩

end Phybook.beam_sag_point_load
