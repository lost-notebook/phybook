module

public import Mathlib

@[expose] public section

namespace Phybook.lyapunov_separation_growth

/-- Growth of a small difference in a chaotic system: `eps_t = eps_0 * exp(lam * t)`. `eps_t`:
difference between two nearby states after time t, in the state's own scaled unit; `eps_0`:
starting difference, in the same unit; `lam`: largest Lyapunov exponent (1/s); `t`: time (s). -/
def formula (ε_t ε_0 lam t : ℝ) : Prop :=
  ε_t = ε_0 * Real.exp (lam * t)

end Phybook.lyapunov_separation_growth
