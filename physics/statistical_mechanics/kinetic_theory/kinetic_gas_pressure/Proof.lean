module

public import physics.statistical_mechanics.kinetic_theory.kinetic_gas_pressure.Formula

public section

namespace Phybook.kinetic_gas_pressure

/-- Add up the average force from molecules hitting one wall. -/
theorem proof : statement := by
  rintro p V N m v2 L vx2 F ⟨hL, hV, hv, hF, h⟩
  simp only [Phybook.fluid_pressure.formula] at *
  unfold formula
  rw [h, hF, hV, hv]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (p V N m v2 L vx2 F : ℝ), assumptions p V N m v2 L vx2 F := by
  exact ⟨1, 1, 1, 1, 3, 1, 1, 1, by norm_num [assumptions,
    Phybook.fluid_pressure.formula]⟩

end Phybook.kinetic_gas_pressure
