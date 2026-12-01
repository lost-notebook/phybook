module

public import Mathlib
public import physics.classical_mechanics.motion.constant_acceleration_position.Formula
public import physics.classical_mechanics.vehicle_dynamics.braking_distance.Formula

@[expose] public section

namespace Phybook.car_stopping_distance

/-- Car: total stopping distance: `d_total = v * t_r + v**2 / (2 * mu * g)`. `d_total`: total
stopping distance (m); `v`: starting speed (m/s); `t_r`: time before braking starts (s); `mu`:
braking friction coefficient between the tyres and road; `g`: strength of gravity (m/s^2). -/
def formula (d_total v t_r μ g : ℝ) : Prop :=
  d_total = v * t_r + v ^ 2 / (2 * μ * g)

/-- Everything the result needs. -/
def assumptions (d_total v t_r μ g d_r d_b : ℝ) : Prop :=
  0 ≤ t_r ∧ 0 < μ ∧ 0 < g ∧ Phybook.constant_acceleration_position.formula d_r 0 v 0 t_r ∧
    Phybook.braking_distance.formula d_b v μ g ∧ d_total = d_r + d_b

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (d_total v t_r μ g d_r d_b : ℝ),
    assumptions d_total v t_r μ g d_r d_b → formula d_total v t_r μ g

end Phybook.car_stopping_distance
