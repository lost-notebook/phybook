module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.convection.newton_convection.Formula

@[expose] public section

namespace Phybook.newton_cooling

/-- Cooling over time: `T = T_f + (T_0 - T_f) * exp(-t * h * A / (m * c))`. `T`: temperature at time
t (K); `T_f`: constant temperature of the surrounding fluid (K); `T_0`: starting temperature
(K); `t`: time since the start (s); `h`: convection coefficient (W/(m^2*K)); `A`: surface area
(m^2); `m`: mass (kg); `c`: specific heat (J/(kg*K)). -/
def formula (T T_f T_0 t h A m c : ℝ) : Prop :=
  T = T_f + (T_0 - T_f) * Real.exp (-t * h * A / (m * c))

/-- Everything the result needs. -/
def assumptions (T T_f T_0 t h A m c : ℝ) (temp dtemp q : ℝ → ℝ) : Prop :=
  0 < h ∧ 0 < A ∧ 0 < m ∧ 0 < c ∧ (∀ s, HasDerivAt temp (dtemp s) s) ∧
    (∀ s, m * c * dtemp s = -q s) ∧
    (∀ s, Phybook.newton_convection.formula (q s) h A (temp s) T_f) ∧
    temp 0 = T_0 ∧ T = temp t

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (T T_f T_0 t h A m c : ℝ) (temp dtemp q : ℝ → ℝ),
    assumptions T T_f T_0 t h A m c temp dtemp q → formula T T_f T_0 t h A m c

end Phybook.newton_cooling
