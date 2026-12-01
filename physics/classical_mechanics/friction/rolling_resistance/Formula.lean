module

public import Mathlib

@[expose] public section

namespace Phybook.rolling_resistance

/-- Rolling resistance: `F_rr = C_rr * N`. `F_rr`: size of the rolling resistance (N); `C_rr`:
measured rolling resistance coefficient; `N`: normal force on the wheel (N). -/
def formula (F_rr C_rr N : ℝ) : Prop :=
  F_rr = C_rr * N

end Phybook.rolling_resistance
