module

public import Mathlib

@[expose] public section

namespace Phybook.fick_first_law

/-- Fick's first law: `J = -D * dc_dx`. `J`: amount crossing each square metre every second
(mol/(m^2*s)); `D`: measured diffusion coefficient (m^2/s); `dc_dx`: rate of change of
concentration with position (mol/m^4). -/
def formula (J D dc_dx : ℝ) : Prop :=
  J = -D * dc_dx

end Phybook.fick_first_law
