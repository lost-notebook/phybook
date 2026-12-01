module

public import physics.thermodynamics_and_heat_transfer.gases.compressed_gas_energy.Formula

public section

namespace Phybook.compressed_gas_energy

/-- Use the gas law to replace amount and temperature in the energy difference. -/
theorem proof : statement := by
  rintro E_x p_1 p_0 V γ n₁ n₀ R T₁ T₀ C_v ⟨_, hC, h1, h2, h3⟩
  simp only [Phybook.ideal_gas_law.formula] at *
  unfold formula
  rw [h3, hC, sub_mul, h1, h2]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (E_x p_1 p_0 V γ n₁ n₀ R T₁ T₀ C_v : ℝ), assumptions E_x p_1 p_0 V γ n₁ n₀ R T₁ T₀ C_v := by
  exact ⟨0, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.ideal_gas_law.formula]⟩

end Phybook.compressed_gas_energy
