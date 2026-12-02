module

public import Mathlib

@[expose] public section

namespace Phybook.logistic_map

/-- Logistic map: `x_next = 4 * mu * x * (1 - x)`. `x_next`: population at the next step, as a
fraction of the largest possible; `mu`: control parameter; `x`: population at this step, as a
fraction of the largest possible. -/
def formula (x_next μ x : ℝ) : Prop :=
  x_next = 4 * μ * x * (1 - x)

end Phybook.logistic_map
