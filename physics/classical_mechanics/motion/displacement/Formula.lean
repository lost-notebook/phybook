module

public import Mathlib

@[expose] public section

namespace Phybook.displacement

/-- Displacement: `dx = x_f - x_i`. `dx`: displacement (m); `x_f`: final position (m); `x_i`:
starting position (m). -/
def formula (Δx x_f x_i : ℝ) : Prop :=
  Δx = x_f - x_i

end Phybook.displacement
