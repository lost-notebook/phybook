module

public import Mathlib
-- For each entry in `derived_from`:
-- public import physics.<sector>.<topic>.<other_id>.Formula

@[expose] public section

namespace Phybook.<rule_id>

/-- <What the formula says, with the meaning and SI unit of each variable.> -/
def formula (x y : ℝ) : Prop :=
  y = 2 * x

-- Only for derived entries:

/-- <Every assumption the result needs.> -/
def assumptions (x y : ℝ) : Prop :=
  0 < x ∧ y = x + x

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ x y : ℝ, assumptions x y → formula x y

end Phybook.<rule_id>
