module

public import physics.electromagnetism.magnetism.solenoid_magnetic_field.Formula

public section

namespace Phybook.solenoid_magnetic_field

/-- Around a rectangle of length `L` with one side inside the coil, only that side adds to the field, and `N` turns pass through it. -/
theorem proof : statement := by
  rintro B μ_0 n I L N Φ_Es Q ε_0 Φ_Bs circ_E dΦ_B circ_B dΦ_E ⟨hL, hn, hE, hB, _, _, _, h⟩
  have h2 : B * L = μ_0 * (N * I) := by rw [← hB, h, hE]; ring
  unfold formula
  rw [hn]
  field_simp
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (B μ_0 n I L N Φ_Es Q ε_0 Φ_Bs circ_E dΦ_B circ_B dΦ_E : ℝ), assumptions B μ_0 n I L N Φ_Es Q ε_0 Φ_Bs circ_E dΦ_B circ_B dΦ_E := by
  exact ⟨0, 1, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, by norm_num [assumptions,
    Phybook.maxwell_equations.formula]⟩

end Phybook.solenoid_magnetic_field
