module

public import Mathlib

@[expose] public section

namespace Phybook.ionic_attraction

/-- Attraction energy of two ions: `U = -k * e**2 / r`. `U`: attraction energy (J); `k`: Coulomb
constant (N*m^2/C^2); `e`: size of an electron's charge (C); `r`: distance between the ions'
centres (m). -/
def formula (U k e r : ℝ) : Prop :=
  U = -(k * e ^ 2 / r)

end Phybook.ionic_attraction
