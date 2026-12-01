module

public import Mathlib
public import physics.relativity.spacetime.lorentz_factor.Formula
public import physics.relativity.spacetime.lorentz_transformation.Formula

@[expose] public section

namespace Phybook.spacetime_interval

/-- Spacetime interval: `c_0**2 * t**2 - x**2 = c_0**2 * t_p**2 - x_p**2`. `c_0`: speed of light in
empty space (m/s); `t`: time in frame S (s); `x`: position in frame S (m); `t_p`: time in frame
S' (s); `x_p`: position in frame S' (m). -/
def formula (c_0 t x t_p x_p : ℝ) : Prop :=
  c_0 ^ 2 * t ^ 2 - x ^ 2 = c_0 ^ 2 * t_p ^ 2 - x_p ^ 2

/-- Everything the result needs. -/
def assumptions (c_0 t x t_p x_p γ v : ℝ) : Prop :=
  0 < c_0 ∧ |v| < c_0 ∧ Phybook.lorentz_factor.formula γ v c_0 ∧
    Phybook.lorentz_transformation.formula x γ x_p v t_p t c_0

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (c_0 t x t_p x_p γ v : ℝ),
    assumptions c_0 t x t_p x_p γ v → formula c_0 t x t_p x_p

end Phybook.spacetime_interval
