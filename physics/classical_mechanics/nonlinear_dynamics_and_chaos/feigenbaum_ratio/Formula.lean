module

public import Mathlib

@[expose] public section

namespace Phybook.feigenbaum_ratio

/-- Feigenbaum ratio of period doublings: `delta_n = (mu_n1 - mu_n) / (mu_n2 - mu_n1)`. `delta_n`:
ratio of the gaps between period doublings; `mu_n`: control parameter at one period doubling;
`mu_n1`: control parameter at the next period doubling; `mu_n2`: control parameter at the one
after that. -/
def formula (δ_n μ_n μ_n1 μ_n2 : ℝ) : Prop :=
  δ_n = (μ_n1 - μ_n) / (μ_n2 - μ_n1)

end Phybook.feigenbaum_ratio
