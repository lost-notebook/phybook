module

public import objects.led_light.results.led_light_resistor.Formula

public section

namespace Phybook.led_light_resistor

/-- The resistor takes the voltage that the LED doesn't use. -/
theorem proof : statement := by
  rintro R V_s V_led i V_R ⟨hi, _, h1, h2⟩
  unfold Phybook.ohms_law.formula at h1
  unfold Phybook.kirchhoff_voltage_law.formula at h2
  simp [Fin.sum_univ_succ] at h2
  unfold formula
  rw [eq_div_iff hi.ne']
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (R V_s V_led i V_R : ℝ), assumptions R V_s V_led i V_R := by
  exact ⟨1, 2, 1, 1, 1, by norm_num [assumptions, Phybook.ohms_law.formula,
    Phybook.kirchhoff_voltage_law.formula, Fin.sum_univ_succ]⟩

end Phybook.led_light_resistor
