module

public import objects.fibre_optic_cable.results.fibre_optic_cable_length.Formula

public section

namespace Phybook.fibre_optic_cable_length

/-- Rearrange the loss formula and take the base-10 logarithm. -/
theorem proof : statement := by
  rintro L a_dB P_0 P_min ⟨ha, h0, hm, h⟩
  simp only [Phybook.fibre_loss.formula] at *
  have e : P_0 / P_min = (10 : ℝ) ^ (a_dB * L / 10) := by
    have hx : -a_dB * L / 10 = -(a_dB * L / 10) := by ring
    rw [h, hx, Real.rpow_neg (by norm_num)]
    field_simp
  unfold formula
  rw [e, Real.logb_rpow (by norm_num) (by norm_num)]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (L a_dB P_0 P_min : ℝ), assumptions L a_dB P_0 P_min := by
  exact ⟨0, 1, 1, 1, by norm_num [assumptions,
    Phybook.fibre_loss.formula]⟩

end Phybook.fibre_optic_cable_length
