module

public import physics.thermodynamics_and_heat_transfer.gases.constant_pressure_work.Formula

public section

namespace Phybook.constant_pressure_work

/-- The force is pressure times area, and the added volume is area times distance. -/
theorem proof : statement := by
  rintro W p ΔV F A d ⟨hA, _, _, hV, h1, h2⟩
  unfold Phybook.fluid_pressure.formula at h1
  unfold Phybook.work.formula at h2
  unfold formula
  rw [h2, h1, hV, Real.cos_zero]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (W p ΔV F A d : ℝ), assumptions W p ΔV F A d := by
  exact ⟨1, 1, 1, 1, 1, 1, by norm_num [assumptions, Phybook.fluid_pressure.formula,
    Phybook.work.formula]⟩

end Phybook.constant_pressure_work
