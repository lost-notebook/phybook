module

public import Mathlib

@[expose] public section

namespace Phybook.critical_damping

/-- Critical damping: `b_c = 2 * sqrt(m * k)`. `b_c`: critical damping coefficient (kg/s); `m`: mass
(kg); `k`: spring constant (N/m). -/
def formula (b_c m k : ℝ) : Prop :=
  b_c = 2 * Real.sqrt (m * k)

/-- Everything the result needs. -/
def assumptions (b_c m k : ℝ) : Prop :=
  0 < m ∧ 0 < k ∧ 0 < b_c ∧ b_c ^ 2 = 4 * m * k

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (b_c m k : ℝ),
    assumptions b_c m k → formula b_c m k

end Phybook.critical_damping
