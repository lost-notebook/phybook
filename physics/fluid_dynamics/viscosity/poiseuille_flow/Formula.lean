module

public import Mathlib

@[expose] public section

namespace Phybook.poiseuille_flow

/-- Poiseuille's law: `Q = pi * dp * R**4 / (8 * mu * L)`. `Q`: volume flow rate (m^3/s); `dp`:
pressure lost along the pipe (Pa); `R`: inside radius of the pipe (m); `mu`: dynamic viscosity
(Pa*s); `L`: pipe length (m). -/
def formula (Q Δp R μ L : ℝ) : Prop :=
  Q = Real.pi * Δp * R ^ 4 / (8 * μ * L)

/-- Everything the result needs. -/
def assumptions (Q Δp R μ L : ℝ) (v : ℝ → ℝ) : Prop :=
  0 < R ∧ 0 < μ ∧ 0 < L ∧ v = (fun r => Δp * (R ^ 2 - r ^ 2) / (4 * μ * L)) ∧
    Q = ∫ r in (0 : ℝ)..R, v r * (2 * Real.pi * r)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (Q Δp R μ L : ℝ) (v : ℝ → ℝ),
    assumptions Q Δp R μ L v → formula Q Δp R μ L

end Phybook.poiseuille_flow
