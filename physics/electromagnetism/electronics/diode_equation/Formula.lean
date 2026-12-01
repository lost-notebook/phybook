module

public import Mathlib

@[expose] public section

namespace Phybook.diode_equation

/-- Ideal diode equation: `I = I_0 * (exp(e_q * V / (k_B * T)) - 1)`. `I`: current through the diode
(A); `I_0`: measured saturation current (A); `e_q`: size of an electron's charge (C); `V`:
voltage across the diode's junction, positive when forward (V); `k_B`: Boltzmann constant (J/K);
`T`: absolute temperature of the junction (K). -/
def formula (I I_0 e_q V k_B T : ℝ) : Prop :=
  I = I_0 * (Real.exp (e_q * V / (k_B * T)) - 1)

end Phybook.diode_equation
