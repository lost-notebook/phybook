module

public import objects.loudspeaker.results.loudspeaker_level_change.Formula

public section

namespace Phybook.loudspeaker_level_change

/-- Subtracting levels compares the two intensities. Their ratio depends only on distance. -/
theorem proof : statement := by
  rintro Δβ r_1 r_2 P I_0 I_1 I_2 β_1 β_2 ⟨hP, hI, hr1, hr2, h1, h2, h3, h4, h5⟩
  simp only [Phybook.spherical_spreading.formula, Phybook.sound_level.formula] at *
  have hπ := Real.pi_pos
  have e1 : 0 < I_1 := by rw [h1]; positivity
  have e2 : 0 < I_2 := by rw [h2]; positivity
  have hq : I_2 / I_0 / (I_1 / I_0) = (r_1 / r_2) ^ 2 := by
    rw [h1, h2]
    field_simp
  unfold formula
  rw [h5, h3, h4, ← mul_sub, ← Real.logb_div (by positivity) (by positivity), hq,
    Real.logb_pow]
  push_cast
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (Δβ r_1 r_2 P I_0 I_1 I_2 β_1 β_2 : ℝ), assumptions Δβ r_1 r_2 P I_0 I_1 I_2 β_1 β_2 := by
  refine ⟨0, 1, 1, 1, 1, _, _, _, _, one_pos, one_pos, one_pos, one_pos, rfl, rfl, rfl, rfl, ?_⟩
  simp

end Phybook.loudspeaker_level_change
