module

public import Mathlib
public import physics.classical_mechanics.forces.weight.Formula
public import physics.classical_mechanics.dynamics.newton_second_law.Formula

@[expose] public section

namespace Phybook.ground_reaction_force

/-- Push from the ground on a moving body: `N_g = m * (g + a)`. `N_g`: total upward push from the
ground (N); `m`: body mass (kg); `g`: strength of gravity (m/s^2); `a`: upward acceleration of
the body's centre of mass (m/s^2). -/
def formula (N_g m g a : ℝ) : Prop :=
  N_g = m * (g + a)

/-- Everything the result needs. -/
def assumptions (N_g m g a W : ℝ) : Prop :=
  0 < m ∧ 0 ≤ N_g ∧ Phybook.weight.formula W m g ∧ Phybook.newton_second_law.formula (N_g - W) m a

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (N_g m g a W : ℝ),
    assumptions N_g m g a W → formula N_g m g a

end Phybook.ground_reaction_force
