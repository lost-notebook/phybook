module

public import Mathlib
public import physics.classical_mechanics.friction.kinetic_friction.Formula
public import physics.classical_mechanics.rotational_motion.torque.Formula

@[expose] public section

namespace Phybook.disc_brake_torque

/-- Disc brake: braking torque: `tau = 2 * mu_k * N * r`. `tau`: size of the total braking torque
(N*m); `mu_k`: coefficient of kinetic friction; `N`: force of each pad on the disc (N); `r`:
effective radius where friction acts (m). -/
def formula (τ μ_k N r : ℝ) : Prop :=
  τ = 2 * μ_k * N * r

/-- Everything the result needs. -/
def assumptions (τ μ_k N r f_k τ_1 : ℝ) : Prop :=
  0 < r ∧ Phybook.kinetic_friction.formula f_k μ_k N ∧ Phybook.torque.formula τ_1 r f_k (Real.pi / 2) ∧
    τ = τ_1 + τ_1

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (τ μ_k N r f_k τ_1 : ℝ),
    assumptions τ μ_k N r f_k τ_1 → formula τ μ_k N r

end Phybook.disc_brake_torque
