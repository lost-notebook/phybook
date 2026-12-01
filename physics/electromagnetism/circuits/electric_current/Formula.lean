module

public import Mathlib

@[expose] public section

namespace Phybook.electric_current

/-- Electric current: `i = dQ / dt`. `i`: average current (A); `dQ`: charge that passes a point (C);
`dt`: time taken (s). -/
def formula (i ΔQ Δt : ℝ) : Prop :=
  i = ΔQ / Δt

end Phybook.electric_current
