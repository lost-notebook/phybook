module

public import objects.gas_stove.results.gas_stove_heating_time.Formula

public section

namespace Phybook.gas_stove_heating_time

/-- The heat reaching the water warms it. -/
theorem proof : statement := by
  rintro t m_w c ΔT η_s P_f Q ⟨hη, hP, h1, h2⟩
  simp only [Phybook.specific_heat.formula] at *
  unfold formula
  rw [eq_div_iff (by positivity), ← h1, h2]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (t m_w c ΔT η_s P_f Q : ℝ), assumptions t m_w c ΔT η_s P_f Q := by
  exact ⟨1, 1, 1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.specific_heat.formula]⟩

end Phybook.gas_stove_heating_time
