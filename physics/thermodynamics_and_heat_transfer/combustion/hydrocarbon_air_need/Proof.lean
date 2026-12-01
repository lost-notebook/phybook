module

public import physics.thermodynamics_and_heat_transfer.combustion.hydrocarbon_air_need.Formula

public section

namespace Phybook.hydrocarbon_air_need

/-- Balance the oxygen atoms, then convert to mass. -/
theorem proof : statement := by
  rintro AF_st r x y M_a M_f n_f n_o m_a m_f ⟨hn, hM, h1, h2, h3, h4⟩
  simp only [Phybook.air_fuel_ratio.formula] at *
  have ho : n_o = n_f * (x + y / 4) := by linarith
  unfold formula
  rw [h4, h2, h3, ho]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (AF_st r x y M_a M_f n_f n_o m_a m_f : ℝ), assumptions AF_st r x y M_a M_f n_f n_o m_a m_f := by
  exact ⟨2, 1, 1, 0, 1, 1, 1, 1, 2, 1, by norm_num [assumptions,
    Phybook.air_fuel_ratio.formula]⟩

end Phybook.hydrocarbon_air_need
