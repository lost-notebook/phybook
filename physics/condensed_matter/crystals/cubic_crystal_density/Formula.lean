module

public import Mathlib
public import physics.fluid_dynamics.pressure.mass_density.Formula

@[expose] public section

namespace Phybook.cubic_crystal_density

/-- Density of a cubic crystal: `rho = n * M / (N_A * a**3)`. `rho`: density (kg/m^3); `n`: atoms in
each repeating cube; `M`: mass of one mole of atoms (kg/mol); `N_A`: Avogadro constant (1/mol);
`a`: side length of the repeating cube (m). -/
def formula (ρ n M N_A a : ℝ) : Prop :=
  ρ = n * M / (N_A * a ^ 3)

/-- Everything the result needs. -/
def assumptions (ρ n M N_A a m : ℝ) : Prop :=
  0 < N_A ∧ 0 < a ∧ m = n * (M / N_A) ∧ Phybook.mass_density.formula ρ m (a ^ 3)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (ρ n M N_A a m : ℝ),
    assumptions ρ n M N_A a m → formula ρ n M N_A a

end Phybook.cubic_crystal_density
