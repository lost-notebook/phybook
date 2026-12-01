module

public import Mathlib

@[expose] public section

namespace Phybook.subshell_capacity

/-- Electrons in a subshell: `N_s = 2 * (2 * l + 1)`. `N_s`: most electrons allowed; `l`: orbital
number: 0, 1, 2, .... -/
def formula (N_s l : ℝ) : Prop :=
  N_s = 2 * (2 * l + 1)

/-- Everything the result needs. -/
def assumptions (N_s l n_m : ℝ) : Prop :=
  0 ≤ l ∧ n_m = l - -l + 1 ∧ N_s = 2 * n_m

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (N_s l n_m : ℝ),
    assumptions N_s l n_m → formula N_s l

end Phybook.subshell_capacity
