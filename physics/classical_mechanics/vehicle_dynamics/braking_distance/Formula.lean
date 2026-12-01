module

public import Mathlib
public import physics.classical_mechanics.forces.weight.Formula
public import physics.classical_mechanics.dynamics.newton_second_law.Formula
public import physics.classical_mechanics.motion.constant_acceleration_speed.Formula

@[expose] public section

namespace Phybook.braking_distance

/-- Braking distance: `d = v**2 / (2 * mu * g)`. `d`: distance from the start of braking to a stop
(m); `v`: speed when braking starts (m/s); `mu`: braking friction coefficient between the tyres
and road; `g`: strength of gravity (m/s^2). -/
def formula (d v μ g : ℝ) : Prop :=
  d = v ^ 2 / (2 * μ * g)

/-- Everything the result needs. -/
def assumptions (d v μ g m W f a : ℝ) : Prop :=
  0 < m ∧ 0 < μ ∧ 0 < g ∧ Phybook.weight.formula W m g ∧ f = μ * W ∧
    Phybook.newton_second_law.formula (-f) m a ∧
    Phybook.constant_acceleration_speed.formula 0 v a d 0

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (d v μ g m W f a : ℝ),
    assumptions d v μ g m W f a → formula d v μ g

end Phybook.braking_distance
