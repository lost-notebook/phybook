module

public import Mathlib
public import physics.classical_mechanics.dynamics.newton_second_law.Formula
public import physics.classical_mechanics.statics.force_equilibrium.Formula
public import physics.classical_mechanics.statics.torque_equilibrium.Formula

@[expose] public section

namespace Phybook.weight_transfer

/-- Weight transfer while braking: `dN = m * a_b * h / L`. `dN`: load moved from the rear wheels to
the front wheels (N); `m`: vehicle mass (kg); `a_b`: size of the braking acceleration (m/s^2);
`h`: height of the centre of mass above the road (m); `L`: distance between the front and rear
axles (m). -/
def formula (ΔN m a_b h L : ℝ) : Prop :=
  ΔN = m * a_b * h / L

/-- Everything the result needs. -/
def assumptions (ΔN m a_b h L F W l_f l_r N_f N_r N_f0 : ℝ) : Prop :=
  0 < L ∧ 0 < m ∧ L = l_f + l_r ∧ Phybook.newton_second_law.formula F m a_b ∧
    Phybook.force_equilibrium.formula ![N_f, N_r, -W] ∧
    Phybook.torque_equilibrium.formula ![N_f * l_f, -(N_r * l_r), -(F * h)] ∧
    Phybook.torque_equilibrium.formula ![N_f0 * l_f, -((W - N_f0) * l_r)] ∧ ΔN = N_f - N_f0

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (ΔN m a_b h L F W l_f l_r N_f N_r N_f0 : ℝ),
    assumptions ΔN m a_b h L F W l_f l_r N_f N_r N_f0 → formula ΔN m a_b h L

end Phybook.weight_transfer
