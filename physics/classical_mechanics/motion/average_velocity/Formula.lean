module

public import Mathlib

@[expose] public section

namespace Phybook.average_velocity

/-- Average velocity: `v_avg = dx / dt`. `v_avg`: average velocity (m/s); `dx`: displacement (m);
`dt`: time taken (s). -/
def formula (v_avg Δx Δt : ℝ) : Prop :=
  v_avg = Δx / Δt

end Phybook.average_velocity
