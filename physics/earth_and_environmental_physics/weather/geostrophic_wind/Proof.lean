module

public import physics.earth_and_environmental_physics.weather.geostrophic_wind.Formula

public section

namespace Phybook.geostrophic_wind

/-- Balance the two accelerations, then solve for wind speed. -/
theorem proof : statement := by
  rintro v_g G_p ρ f_c Ω φ a_c ⟨hρ, hf, hv, ⟨_, h1⟩, h2⟩
  have ha := abs_pos.mpr hf
  rw [h1, abs_mul, abs_of_nonneg hv, div_eq_iff hρ.ne'] at h2
  unfold formula
  rw [eq_div_iff (by positivity), h2]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v_g G_p ρ f_c Ω φ a_c : ℝ), assumptions v_g G_p ρ f_c Ω φ a_c := by
  exact ⟨0, 0, 1, 2, 1, Real.pi / 2, 0, by norm_num [assumptions,
    Phybook.coriolis_parameter.formula]⟩

end Phybook.geostrophic_wind
