module

public import Mathlib
public import physics.fluid_dynamics.pressure.fluid_pressure.Formula

@[expose] public section

namespace Phybook.kinetic_gas_pressure

/-- Gas pressure from moving molecules: `p * V = N * m * v2 / 3`. `p`: pressure (Pa); `V`: volume
(m^3); `N`: number of molecules; `m`: mass of one molecule (kg); `v2`: average of the molecular
speeds squared (m^2/s^2). -/
def formula (p V N m v2 : ℝ) : Prop :=
  p * V = N * m * v2 / 3

/-- Everything the result needs. -/
def assumptions (p V N m v2 L vx2 F : ℝ) : Prop :=
  0 < L ∧ V = L ^ 3 ∧ vx2 = v2 / 3 ∧ F = N * (m * vx2 / L) ∧
    Phybook.fluid_pressure.formula p F (L ^ 2)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (p V N m v2 L vx2 F : ℝ),
    assumptions p V N m v2 L vx2 F → formula p V N m v2

end Phybook.kinetic_gas_pressure
