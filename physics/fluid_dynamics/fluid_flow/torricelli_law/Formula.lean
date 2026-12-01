module

public import Mathlib
public import physics.fluid_dynamics.fluid_flow.bernoulli_equation.Formula

@[expose] public section

namespace Phybook.torricelli_law

/-- Torricelli's law: `v = sqrt(2 * g * h)`. `v`: ideal speed of the fluid leaving the hole (m/s);
`g`: strength of gravity (m/s^2); `h`: height of the surface above the hole (m). -/
def formula (v g h : ℝ) : Prop :=
  v = Real.sqrt (2 * g * h)

/-- Everything the result needs. -/
def assumptions (v g h p ρ : ℝ) : Prop :=
  0 < ρ ∧ 0 < g ∧ 0 ≤ h ∧ 0 ≤ v ∧ Phybook.bernoulli_equation.formula p ρ 0 g h p v 0

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v g h p ρ : ℝ),
    assumptions v g h p ρ → formula v g h

end Phybook.torricelli_law
