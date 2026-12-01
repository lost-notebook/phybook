module

public import Mathlib
public import physics.fluid_dynamics.lift.lift_force.Formula
public import physics.classical_mechanics.dynamics.newton_second_law.Formula

@[expose] public section

namespace Phybook.stall_speed

/-- Stall speed in level flight: `v_s = sqrt(2 * W / (rho * S * C_Lmax))`. `v_s`: stall speed (m/s);
`W`: size of the weight (N); `rho`: air density (kg/m^3); `S`: wing reference area (m^2);
`C_Lmax`: largest measured lift coefficient. -/
def formula (v_s W ρ S C_Lmax : ℝ) : Prop :=
  v_s = Real.sqrt (2 * W / (ρ * S * C_Lmax))

/-- Everything the result needs. -/
def assumptions (v_s W ρ S C_Lmax L m a : ℝ) : Prop :=
  0 < ρ ∧ 0 < S ∧ 0 < C_Lmax ∧ 0 < m ∧ 0 ≤ v_s ∧ a = 0 ∧
    Phybook.lift_force.formula L C_Lmax ρ S v_s ∧
    Phybook.newton_second_law.formula (L - W) m a

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v_s W ρ S C_Lmax L m a : ℝ),
    assumptions v_s W ρ S C_Lmax L m a → formula v_s W ρ S C_Lmax

end Phybook.stall_speed
