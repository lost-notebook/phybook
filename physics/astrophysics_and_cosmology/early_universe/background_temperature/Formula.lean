module

public import Mathlib

@[expose] public section

namespace Phybook.background_temperature

/-- Past temperature of the cosmic background: `T = T_0 * (1 + z)`. `T`: radiation temperature then
(K); `T_0`: radiation temperature now, about 2.73 K (K); `z`: cosmological redshift. -/
def formula (T T_0 z : ℝ) : Prop :=
  T = T_0 * (1 + z)

/-- Everything the result needs. -/
def assumptions (T T_0 z a a_0 : ℝ) : Prop :=
  0 < a ∧ 0 < a_0 ∧ T * a = T_0 * a_0 ∧ 1 + z = a_0 / a

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (T T_0 z a a_0 : ℝ),
    assumptions T T_0 z a a_0 → formula T T_0 z

end Phybook.background_temperature
