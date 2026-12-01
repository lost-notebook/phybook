module

public import Mathlib
public import physics.fluid_dynamics.pressure.mass_density.Formula
public import physics.classical_mechanics.forces.weight.Formula
public import physics.fluid_dynamics.pressure.fluid_pressure.Formula
public import physics.classical_mechanics.dynamics.newton_second_law.Formula

@[expose] public section

namespace Phybook.hydrostatic_pressure

/-- Pressure with depth: `p = p_0 + rho * g * h`. `p`: pressure at depth h (Pa); `p_0`: pressure at
the top (Pa); `rho`: fluid density (kg/m^3); `g`: strength of gravity (m/s^2); `h`: depth below
the top (m). -/
def formula (p p_0 ρ g h : ℝ) : Prop :=
  p = p_0 + ρ * g * h

/-- Everything the result needs. -/
def assumptions (p p_0 ρ g h A V m W F F_0 a : ℝ) : Prop :=
  0 < A ∧ 0 < h ∧ 0 < m ∧ V = A * h ∧ a = 0 ∧ Phybook.mass_density.formula ρ m V ∧
    Phybook.weight.formula W m g ∧ Phybook.fluid_pressure.formula p F A ∧
    Phybook.fluid_pressure.formula p_0 F_0 A ∧
    Phybook.newton_second_law.formula (F - F_0 - W) m a

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (p p_0 ρ g h A V m W F F_0 a : ℝ),
    assumptions p p_0 ρ g h A V m W F F_0 a → formula p p_0 ρ g h

end Phybook.hydrostatic_pressure
