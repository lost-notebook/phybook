module

public import Mathlib
public import physics.fluid_dynamics.drag.air_drag.Formula
public import physics.classical_mechanics.dynamics.newton_second_law.Formula

@[expose] public section

namespace Phybook.drag_deceleration

/-- Ballistic coefficient and drag: `B = m / (C_d * A_b); a_d = rho * v**2 / (2 * B)`. `B`:
ballistic coefficient (kg/m^2); `m`: mass (kg); `C_d`: drag coefficient; `A_b`: reference area
used to measure C_d (m^2); `a_d`: size of the acceleration caused by drag (m/s^2); `rho`: air
density (kg/m^3); `v`: speed relative to the air (m/s). -/
def formula (B m C_d A_b a_d ρ v : ℝ) : Prop :=
  B = m / (C_d * A_b) ∧ a_d = ρ * v ^ 2 / (2 * B)

/-- Everything the result needs. -/
def assumptions (B m C_d A_b a_d ρ v F_d : ℝ) : Prop :=
  0 < m ∧ 0 < C_d ∧ 0 < A_b ∧ B = m / (C_d * A_b) ∧ Phybook.air_drag.formula F_d C_d ρ A_b v ∧
    Phybook.newton_second_law.formula F_d m a_d

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (B m C_d A_b a_d ρ v F_d : ℝ),
    assumptions B m C_d A_b a_d ρ v F_d → formula B m C_d A_b a_d ρ v

end Phybook.drag_deceleration
