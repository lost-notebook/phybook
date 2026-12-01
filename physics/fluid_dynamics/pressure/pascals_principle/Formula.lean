module

public import Mathlib

@[expose] public section

namespace Phybook.pascals_principle

/-- Pascal's principle: `dp_1 = dp_2`. `dp_1`: change in pressure at one point (Pa); `dp_2`: change
in pressure at another point (Pa). -/
def formula (Δp_1 Δp_2 : ℝ) : Prop :=
  Δp_1 = Δp_2

end Phybook.pascals_principle
