module

public import physics.optics.light_sources_and_detectors.photodiode_response.Formula

public section

namespace Phybook.photodiode_response

/-- Multiply the photons each second by the charge from each useful photon. -/
theorem proof : statement := by
  rintro R_p η_q e lam h c_0 P E f i ⟨hh, hc, hl, hf, hP, h1, h2, h3, h4⟩
  simp only [Phybook.photon_energy.formula, Phybook.wave_speed.formula] at *
  unfold formula
  rw [h4, h3, h1, h2]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (R_p η_q e lam h c_0 P E f i : ℝ), assumptions R_p η_q e lam h c_0 P E f i := by
  exact ⟨1, 1, 1, 1, 1, 1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.photon_energy.formula,
    Phybook.wave_speed.formula]⟩

end Phybook.photodiode_response
