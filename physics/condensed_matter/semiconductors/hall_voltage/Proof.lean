module

public import physics.condensed_matter.semiconductors.hall_voltage.Formula

public section

namespace Phybook.hall_voltage

/-- The electric and magnetic forces balance. -/
theorem proof : statement := by
  rintro V_H i B n q t w v E F_e F_m ⟨hn, hq, ht, hw, h1, h2, h3, h4, h5⟩
  simp only [Phybook.electric_field.formula, Phybook.magnetic_force_on_charge.formula, Phybook.uniform_field_voltage.formula] at *
  rw [Real.sin_pi_div_two, mul_one] at h3
  unfold formula
  rw [h5, h2, h4, h3, h1]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (V_H i B n q t w v E F_e F_m : ℝ), assumptions V_H i B n q t w v E F_e F_m := by
  exact ⟨0, 0, 1, 1, 1, 1, 1, 0, 0, 0, 0, by norm_num [assumptions,
    Phybook.electric_field.formula, Phybook.magnetic_force_on_charge.formula,
    Phybook.uniform_field_voltage.formula]⟩

end Phybook.hall_voltage
