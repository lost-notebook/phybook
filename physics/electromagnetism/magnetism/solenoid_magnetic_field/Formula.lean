module

public import Mathlib
public import physics.electromagnetism.maxwells_equations.maxwell_equations.Formula

@[expose] public section

namespace Phybook.solenoid_magnetic_field

/-- Magnetic field inside a long solenoid: `B = mu_0 * n * I`. `B`: size of the magnetic field
inside the solenoid (T); `mu_0`: permeability of empty space (T*m/A); `n`: number of turns per
metre of length (1/m); `I`: current in the wire (A). -/
def formula (B μ_0 n I : ℝ) : Prop :=
  B = μ_0 * n * I

/-- Everything the result needs. -/
def assumptions (B μ_0 n I L N Φ_Es Q ε_0 Φ_Bs circ_E dΦ_B circ_B dΦ_E : ℝ) : Prop :=
  0 < L ∧ n = N / L ∧ dΦ_E = 0 ∧ circ_B = B * L ∧
    Phybook.maxwell_equations.formula Φ_Es Q ε_0 Φ_Bs circ_E dΦ_B circ_B μ_0 (N * I) dΦ_E

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (B μ_0 n I L N Φ_Es Q ε_0 Φ_Bs circ_E dΦ_B circ_B dΦ_E : ℝ),
    assumptions B μ_0 n I L N Φ_Es Q ε_0 Φ_Bs circ_E dΦ_B circ_B dΦ_E → formula B μ_0 n I

end Phybook.solenoid_magnetic_field
