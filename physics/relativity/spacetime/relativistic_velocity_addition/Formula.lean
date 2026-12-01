module

public import Mathlib
public import physics.relativity.spacetime.lorentz_transformation.Formula

@[expose] public section

namespace Phybook.relativistic_velocity_addition

/-- Relativistic velocity addition: `u = (u_p + v) / (1 + u_p * v / c_0**2)`. `u`: object's velocity
in frame S (m/s); `u_p`: object's velocity in frame S' (m/s); `v`: velocity of S' relative to S
(m/s); `c_0`: speed of light in empty space (m/s). -/
def formula (u u_p v c_0 : ℝ) : Prop :=
  u = (u_p + v) / (1 + u_p * v / c_0 ^ 2)

/-- Everything the result needs. -/
def assumptions (u u_p v c_0 x t x_p t_p γ : ℝ) : Prop :=
  0 < c_0 ∧ 0 < γ ∧ 0 < t_p ∧ 0 < 1 + u_p * v / c_0 ^ 2 ∧ x_p = u_p * t_p ∧ u = x / t ∧
    Phybook.lorentz_transformation.formula x γ x_p v t_p t c_0

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (u u_p v c_0 x t x_p t_p γ : ℝ),
    assumptions u u_p v c_0 x t x_p t_p γ → formula u u_p v c_0

end Phybook.relativistic_velocity_addition
