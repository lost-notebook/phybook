module

public import Mathlib
public import physics.classical_mechanics.forces.weight.Formula
public import physics.classical_mechanics.statics.force_equilibrium.Formula
public import physics.classical_mechanics.dynamics.newton_second_law.Formula
public import physics.classical_mechanics.statics.torque_equilibrium.Formula

@[expose] public section

namespace Phybook.rollover_limit

/-- Rollover limit on a flat turn: `a_y = g * t / (2 * h)`. `a_y`: sideways acceleration when the
inside wheels are about to lift (m/s^2); `g`: strength of gravity (m/s^2); `t`: distance between
the left and right wheels (m); `h`: height of the centre of mass above the road (m). -/
def formula (a_y g t h : ℝ) : Prop :=
  a_y = g * t / (2 * h)

/-- Everything the result needs. -/
def assumptions (a_y g t h m W N F : ℝ) : Prop :=
  0 < m ∧ 0 < h ∧ Phybook.weight.formula W m g ∧ Phybook.force_equilibrium.formula ![N, -W] ∧
    Phybook.newton_second_law.formula F m a_y ∧
    Phybook.torque_equilibrium.formula ![N * (t / 2), -(F * h)]

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (a_y g t h m W N F : ℝ),
    assumptions a_y g t h m W N F → formula a_y g t h

end Phybook.rollover_limit
