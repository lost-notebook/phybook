module

public import Mathlib

@[expose] public section

namespace Phybook.average_acceleration

/-- Average acceleration: `a_avg = dv / dt`. `a_avg`: average acceleration (m/s^2); `dv`: change in
velocity (m/s); `dt`: time taken (s). -/
def formula (a_avg Δv Δt : ℝ) : Prop :=
  a_avg = Δv / Δt

end Phybook.average_acceleration
