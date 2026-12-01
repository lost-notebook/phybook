module

public import Mathlib

@[expose] public section

namespace Phybook.advance_ratio

/-- Propeller advance ratio: `J_p = v / (n * D)`. `J_p`: advance ratio; `v`: airspeed along the
propeller shaft (m/s); `n`: spin speed, in turns per second (rev/s); `D`: propeller diameter
(m). -/
def formula (J_p v n D : ℝ) : Prop :=
  J_p = v / (n * D)

end Phybook.advance_ratio
