module

public import Mathlib
public import physics.fluid_dynamics.fluid_flow.volume_flow_rate.Formula
public import physics.fluid_dynamics.fluid_flow.torricelli_law.Formula

@[expose] public section

namespace Phybook.water_tank_and_tap_flow_rate

/-- Water tank and tap: ideal flow rate: `Q = A_j * sqrt(2 * g * h)`. `Q`: volume flow rate (m^3/s);
`A_j`: area of the stream where it's narrowest (m^2); `g`: strength of gravity (m/s^2); `h`:
height of the surface above the opening (m). -/
def formula (Q A_j g h : ℝ) : Prop :=
  Q = A_j * Real.sqrt (2 * g * h)

/-- Everything the result needs. -/
def assumptions (Q A_j g h v : ℝ) : Prop :=
  0 < A_j ∧ 0 < g ∧ 0 ≤ h ∧ Phybook.volume_flow_rate.formula Q A_j v ∧
    Phybook.torricelli_law.formula v g h

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (Q A_j g h v : ℝ),
    assumptions Q A_j g h v → formula Q A_j g h

end Phybook.water_tank_and_tap_flow_rate
