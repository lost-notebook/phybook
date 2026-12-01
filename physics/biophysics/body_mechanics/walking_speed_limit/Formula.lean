module

public import Mathlib
public import physics.classical_mechanics.forces.weight.Formula
public import physics.classical_mechanics.dynamics.centripetal_force.Formula

@[expose] public section

namespace Phybook.walking_speed_limit

/-- Simple walking speed limit: `v_w = sqrt(g * L)`. `v_w`: ideal walking speed limit (m/s); `g`:
strength of gravity (m/s^2); `L`: leg length (m). -/
def formula (v_w g L : ℝ) : Prop :=
  v_w = Real.sqrt (g * L)

/-- Everything the result needs. -/
def assumptions (v_w g L m W : ℝ) : Prop :=
  0 < m ∧ 0 < L ∧ 0 ≤ v_w ∧ Phybook.weight.formula W m g ∧ Phybook.centripetal_force.formula W m v_w L

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v_w g L m W : ℝ),
    assumptions v_w g L m W → formula v_w g L

end Phybook.walking_speed_limit
