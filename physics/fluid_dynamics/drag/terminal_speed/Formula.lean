module

public import Mathlib
public import physics.fluid_dynamics.drag.air_drag.Formula
public import physics.classical_mechanics.dynamics.newton_second_law.Formula

@[expose] public section

namespace Phybook.terminal_speed

/-- Terminal speed: `v_t = sqrt(2 * W / (C_d * rho * A_b))`. `v_t`: terminal speed (m/s); `W`: size
of the weight (N); `C_d`: measured drag coefficient; `rho`: air density (kg/m^3); `A_b`:
reference area used to measure C_d (m^2). -/
def formula (v_t W C_d ρ A_b : ℝ) : Prop :=
  v_t = Real.sqrt (2 * W / (C_d * ρ * A_b))

/-- Everything the result needs. -/
def assumptions (v_t W C_d ρ A_b F_d m a : ℝ) : Prop :=
  0 < C_d ∧ 0 < ρ ∧ 0 < A_b ∧ 0 < m ∧ 0 ≤ v_t ∧ a = 0 ∧
    Phybook.air_drag.formula F_d C_d ρ A_b v_t ∧
    Phybook.newton_second_law.formula (W - F_d) m a

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v_t W C_d ρ A_b F_d m a : ℝ),
    assumptions v_t W C_d ρ A_b F_d m a → formula v_t W C_d ρ A_b

end Phybook.terminal_speed
