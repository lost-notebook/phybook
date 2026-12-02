module

public import Mathlib
public import physics.electromagnetism.maxwells_equations.maxwell_equations.Formula

@[expose] public section

namespace Phybook.toroid_magnetic_field

/-- Magnetic field inside a toroid: `B = mu_0 * N * I / (2 * pi * r)`. `B`: size of the magnetic
field inside the toroid (T); `mu_0`: permeability of empty space (T*m/A); `N`: total number of
turns; `I`: current in the wire (A); `r`: distance from the toroid's central axis (m). -/
def formula (B μ_0 N I r : ℝ) : Prop :=
  B = μ_0 * N * I / (2 * Real.pi * r)

/-- Everything the result needs. -/
def assumptions (B μ_0 N I r Φ_Es Q ε_0 Φ_Bs circ_E dΦ_B circ_B dΦ_E : ℝ) : Prop :=
  0 < r ∧ dΦ_E = 0 ∧ circ_B = B * (2 * Real.pi * r) ∧
    Phybook.maxwell_equations.formula Φ_Es Q ε_0 Φ_Bs circ_E dΦ_B circ_B μ_0 (N * I) dΦ_E

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (B μ_0 N I r Φ_Es Q ε_0 Φ_Bs circ_E dΦ_B circ_B dΦ_E : ℝ),
    assumptions B μ_0 N I r Φ_Es Q ε_0 Φ_Bs circ_E dΦ_B circ_B dΦ_E → formula B μ_0 N I r

end Phybook.toroid_magnetic_field
