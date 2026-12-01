module

public import Mathlib

@[expose] public section

namespace Phybook.inductance

/-- Inductance: `V = L * di_dt`. `V`: voltage drop across the inductor, in the direction of the
current (V); `L`: inductance (H); `di_dt`: rate of change of the current (A/s). -/
def formula (V L di_dt : ℝ) : Prop :=
  V = L * di_dt

end Phybook.inductance
