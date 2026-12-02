module

public import physics.earth_and_environmental_physics.geomagnetism.geomagnetic_inclination.Formula

public section

namespace Phybook.geomagnetic_inclination

/-- The downward part over the northward part is `2 * cos θ / sin θ` with a minus sign, which is
twice the tangent of the latitude. -/
theorem proof : statement := by
  rintro I lam_m B_r B_θ μ_0 m θ r ⟨hμ, hm, hr, hθ1, hθ2, _, _, ⟨h1, h2⟩, hI, hl⟩
  have hs : Real.sin θ ≠ 0 := (Real.sin_pos_of_pos_of_lt_pi hθ1 hθ2).ne'
  unfold formula
  rw [hI, h1, h2, hl, Real.tan_eq_sin_div_cos, Real.sin_sub_pi_div_two, Real.cos_sub_pi_div_two]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (I lam_m B_r B_θ μ_0 m θ r : ℝ), assumptions I lam_m B_r B_θ μ_0 m θ r := by
  refine ⟨0, 0, 0, Real.sin (Real.pi / 2) / (4 * Real.pi), 1, 1, Real.pi / 2, 1, by norm_num, by norm_num,
    by norm_num, by positivity, by linarith [Real.pi_pos], by linarith [Real.pi_pos],
    by linarith [Real.pi_pos], ⟨?_, ?_⟩, ?_, by ring⟩
  · simp [Real.cos_pi_div_two]
  · ring
  · simp

end Phybook.geomagnetic_inclination
