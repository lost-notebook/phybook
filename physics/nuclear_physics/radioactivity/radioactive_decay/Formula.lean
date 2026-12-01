module

public import Mathlib

@[expose] public section

namespace Phybook.radioactive_decay

/-- Radioactive decay: `N = N_0 * exp(-lam * t)`. `N`: average number of unstable nuclei left;
`N_0`: starting number; `lam`: decay constant (1/s); `t`: time (s). -/
def formula (N N_0 lam t : ℝ) : Prop :=
  N = N_0 * Real.exp (-lam * t)

/-- Everything the result needs. -/
def assumptions (N N_0 lam t k : ℝ) (y : ℝ → ℝ) : Prop :=
  k = lam ∧ (∀ s, HasDerivAt y (-(k * y s)) s) ∧ y 0 = N_0 ∧ N = y t

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (N N_0 lam t k : ℝ) (y : ℝ → ℝ),
    assumptions N N_0 lam t k y → formula N N_0 lam t

end Phybook.radioactive_decay
