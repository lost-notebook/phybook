module

public import objects.solar_cell.results.solar_cell_longest_wavelength.Formula

public section

namespace Phybook.solar_cell_longest_wavelength

/-- Use the photon's frequency to link its energy and wavelength. -/
theorem proof : statement := by
  rintro lam_max h c_0 E_g f ⟨hh, hf, h1, h2⟩
  simp only [Phybook.photon_energy.formula, Phybook.wave_speed.formula] at *
  unfold formula
  rw [h1, h2]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (lam_max h c_0 E_g f : ℝ), assumptions lam_max h c_0 E_g f := by
  exact ⟨1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.photon_energy.formula,
    Phybook.wave_speed.formula]⟩

end Phybook.solar_cell_longest_wavelength
