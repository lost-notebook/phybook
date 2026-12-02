module

public import Mathlib
public import physics.classical_mechanics.nonlinear_dynamics_and_chaos.logistic_map.Formula

@[expose] public section

namespace Phybook.logistic_fixed_point

/-- Steady value of the logistic map: `x_s = 1 - 1 / (4 * mu)`. `x_s`: steady value that the map
returns unchanged, other than 0; `mu`: control parameter. -/
def formula (x_s μ : ℝ) : Prop :=
  x_s = 1 - 1 / (4 * μ)

/-- Everything the result needs. -/
def assumptions (x_s μ : ℝ) : Prop :=
  0 < μ ∧ x_s ≠ 0 ∧ Phybook.logistic_map.formula x_s μ x_s

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (x_s μ : ℝ),
    assumptions x_s μ → formula x_s μ

end Phybook.logistic_fixed_point
