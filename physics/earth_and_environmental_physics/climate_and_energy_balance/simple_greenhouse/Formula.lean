module

public import Mathlib

@[expose] public section

namespace Phybook.simple_greenhouse

/-- One-layer greenhouse model: `T_s = 2**(1/4) * T_e`. `T_s`: surface temperature in this model
(K); `T_e`: effective radiating temperature (K). -/
def formula (T_s T_e : ℝ) : Prop :=
  T_s = 2 ^ (1 / 4 : ℝ) * T_e

/-- Everything the result needs. -/
def assumptions (T_s T_e T_a : ℝ) : Prop :=
  0 < T_s ∧ 0 < T_e ∧ T_a = T_e ∧ T_s ^ 4 = T_e ^ 4 + T_a ^ 4

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (T_s T_e T_a : ℝ),
    assumptions T_s T_e T_a → formula T_s T_e

end Phybook.simple_greenhouse
