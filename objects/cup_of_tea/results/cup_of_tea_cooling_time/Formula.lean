module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.convection.newton_cooling.Formula

@[expose] public section

namespace Phybook.cup_of_tea_cooling_time

/-- Cup of tea: cooling time: `t = (m * c / (h * A)) * log((T_0 - T_f) / (T - T_f))`. `t`: time
needed (s); `m`: mass of the tea (kg); `c`: specific heat of the tea (J/(kg*K)); `h`: measured
overall heat-loss coefficient (W/(m^2*K)); `A`: area used to find h (m^2); `T_0`: starting
temperature (K); `T_f`: room temperature (K); `T`: target temperature (K). -/
def formula (t m c h A T_0 T_f T : ℝ) : Prop :=
  t = m * c / (h * A) * Real.log ((T_0 - T_f) / (T - T_f))

/-- Everything the result needs. -/
def assumptions (t m c h A T_0 T_f T : ℝ) : Prop :=
  0 < m ∧ 0 < c ∧ 0 < h ∧ 0 < A ∧ T_f < T ∧ T ≤ T_0 ∧
    Phybook.newton_cooling.formula T T_f T_0 t h A m c

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (t m c h A T_0 T_f T : ℝ),
    assumptions t m c h A T_0 T_f T → formula t m c h A T_0 T_f T

end Phybook.cup_of_tea_cooling_time
