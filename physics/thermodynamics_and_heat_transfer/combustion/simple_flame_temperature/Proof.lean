module

public import physics.thermodynamics_and_heat_transfer.combustion.simple_flame_temperature.Formula

public section

namespace Phybook.simple_flame_temperature

/-- The heat released equals the heat needed to warm the burned gases. -/
theorem proof : statement := by
  rintro T_ad T_0 q_f AF c_p Q m_a m_f ⟨hf, ha, hc, h1, h2, h3⟩
  simp only [Phybook.air_fuel_ratio.formula, Phybook.combustion_heat.formula, Phybook.specific_heat.formula] at *
  have h4 : T_ad - T_0 = m_f * q_f / ((m_f + m_a) * c_p) := by
    rw [eq_div_iff (by positivity), ← h2, h3]
    ring
  have h5 : q_f / ((1 + AF) * c_p) = m_f * q_f / ((m_f + m_a) * c_p) := by
    rw [h1]
    field_simp
  unfold formula
  rw [h5, ← h4]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (T_ad T_0 q_f AF c_p Q m_a m_f : ℝ), assumptions T_ad T_0 q_f AF c_p Q m_a m_f := by
  exact ⟨2, 1, 2, 1, 1, 2, 1, 1, by norm_num [assumptions,
    Phybook.air_fuel_ratio.formula,
    Phybook.combustion_heat.formula,
    Phybook.specific_heat.formula]⟩

end Phybook.simple_flame_temperature
