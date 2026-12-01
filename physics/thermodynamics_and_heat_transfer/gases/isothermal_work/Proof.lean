module

public import physics.thermodynamics_and_heat_transfer.gases.isothermal_work.Formula

public section

namespace Phybook.isothermal_work

/-- Put the ideal gas pressure into the work integral. -/
theorem proof : statement := by
  rintro W n R T V_2 V_1 p ⟨h1, h2, hp, hW⟩
  have h : ∫ V in V_1..V_2, p V = ∫ V in V_1..V_2, n * R * T * V⁻¹ := by
    apply intervalIntegral.integral_congr
    intro V hV
    have hpos : 0 < V := lt_of_lt_of_le (lt_min h1 h2) hV.1
    have e := hp V hpos
    unfold Phybook.ideal_gas_law.formula at e
    change p V = n * R * T * V⁻¹
    rw [← e]
    field_simp
  unfold formula
  rw [hW, h, intervalIntegral.integral_const_mul, integral_inv_of_pos h1 h2]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (W n R T V_2 V_1 : ℝ) (p : ℝ → ℝ), assumptions W n R T V_2 V_1 p := by
  refine ⟨_, 1, 1, 1, 1, 1, fun V => V⁻¹, one_pos, one_pos, fun V hV => ?_, rfl⟩
  unfold Phybook.ideal_gas_law.formula
  field_simp

end Phybook.isothermal_work
