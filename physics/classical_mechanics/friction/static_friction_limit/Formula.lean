module

public import Mathlib

@[expose] public section

namespace Phybook.static_friction_limit

/-- Maximum static friction: `f_max = mu_s * N`. `f_max`: largest possible static friction (N);
`mu_s`: measured coefficient of static friction; `N`: normal force (N). -/
def formula (f_max μ_s N : ℝ) : Prop :=
  f_max = μ_s * N

end Phybook.static_friction_limit
