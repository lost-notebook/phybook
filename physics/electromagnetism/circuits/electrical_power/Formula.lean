module

public import Mathlib

@[expose] public section

namespace Phybook.electrical_power

/-- Electrical power: `P = V * i`. `P`: electrical power (W); `V`: voltage across the part (V); `i`:
current through the part (A). -/
def formula (P V i : ℝ) : Prop :=
  P = V * i

end Phybook.electrical_power
