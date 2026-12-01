module

public import physics.atomic_and_molecular_physics.spectra.hydrogen_spectrum.Formula

public section

namespace Phybook.hydrogen_spectrum

/-- The photon's energy equals the difference between the levels. -/
theorem proof : statement := by
  rintro lam Ry n_1 n_2 h c_0 E_1 E_2 E_p f ⟨hl, hh, hc, hn, hlt, h1, h2, h3, h4, h5⟩
  simp only [Phybook.photon_energy.formula, Phybook.wave_speed.formula] at *
  have hn2 : 0 < n_2 := hn.trans hlt
  have hf : f = c_0 / lam := by rw [eq_div_iff hl.ne', h5]
  have e : h * c_0 * (1 / lam) = h * c_0 * (Ry * (1 / n_1 ^ 2 - 1 / n_2 ^ 2)) := by
    have e1 : h * c_0 * (1 / lam) = E_p := by
      rw [h4, hf]
      ring
    rw [e1, h3, h1, h2]
    ring
  unfold formula
  exact mul_left_cancel₀ (mul_pos hh hc).ne' e

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (lam Ry n_1 n_2 h c_0 E_1 E_2 E_p f : ℝ), assumptions lam Ry n_1 n_2 h c_0 E_1 E_2 E_p f := by
  exact ⟨1, 4 / 3, 1, 2, 1, 1, -4 / 3, -1 / 3, 1, 1, by norm_num [assumptions,
    Phybook.photon_energy.formula,
    Phybook.wave_speed.formula]⟩

end Phybook.hydrogen_spectrum
