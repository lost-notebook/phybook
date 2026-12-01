module

public import Mathlib

@[expose] public section

namespace Phybook.voltage

/-- Voltage: `V_ab = W_ab / q`. `V_ab`: voltage from a to b (V); `W_ab`: work done by the electric
force as the charge moves from a to b (J); `q`: charge that moves (C). -/
def formula (V_ab W_ab q : ℝ) : Prop :=
  V_ab = W_ab / q

end Phybook.voltage
