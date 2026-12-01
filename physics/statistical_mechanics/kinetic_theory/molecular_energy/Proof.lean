module

public import physics.statistical_mechanics.kinetic_theory.molecular_energy.Formula

public section

namespace Phybook.molecular_energy

/-- Compare the two formulas for pressure times volume. -/
theorem proof : statement := by
  rintro K_av k_B T p V N n R m v2 ⟨hN, h1, h2, h3, h4⟩
  simp only [Phybook.ideal_gas_law.formula, Phybook.kinetic_gas_pressure.formula] at *
  rw [h3, h1] at h4
  unfold formula
  apply mul_left_cancel₀ hN.ne'
  rw [h2]
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (K_av k_B T p V N n R m v2 : ℝ), assumptions K_av k_B T p V N n R m v2 := by
  exact ⟨3 / 2, 1, 1, 1, 1, 1, 1, 1, 3, 1, by norm_num [assumptions,
    Phybook.ideal_gas_law.formula,
    Phybook.kinetic_gas_pressure.formula]⟩

end Phybook.molecular_energy
