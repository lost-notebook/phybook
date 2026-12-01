module

public import Mathlib

@[expose] public section

namespace Phybook.impulse

/-- Impulse: `J = F_avg * dt`. `J`: impulse along one direction (N*s); `F_avg`: average force along
the same direction (N); `dt`: time the force acts for (s). -/
def formula (J F_avg Δt : ℝ) : Prop :=
  J = F_avg * Δt

end Phybook.impulse
