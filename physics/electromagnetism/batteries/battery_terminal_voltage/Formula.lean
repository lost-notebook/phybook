module

public import Mathlib

@[expose] public section

namespace Phybook.battery_terminal_voltage

/-- Battery voltage under load: `V = emf - i * r`. `V`: voltage across the battery's terminals (V);
`emf`: battery voltage with no current flowing (V); `i`: current supplied by the battery (A);
`r`: measured internal resistance (ohm). -/
def formula (V emf i r : ℝ) : Prop :=
  V = emf - i * r

end Phybook.battery_terminal_voltage
