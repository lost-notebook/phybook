module

public import Mathlib

@[expose] public section

namespace Phybook.capacitance

/-- Capacitance: `C = Q / V`. `C`: capacitance (F); `Q`: size of the charge on each plate (C); `V`:
size of the voltage between the plates (V). -/
def formula (C Q V : ℝ) : Prop :=
  C = Q / V

end Phybook.capacitance
