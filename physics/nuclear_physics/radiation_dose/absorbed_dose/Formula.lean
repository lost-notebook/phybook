module

public import Mathlib

@[expose] public section

namespace Phybook.absorbed_dose

/-- Absorbed dose: `D_a = E_a / m`. `D_a`: absorbed dose (Gy); `E_a`: radiation energy absorbed (J);
`m`: mass that absorbs it (kg). -/
def formula (D_a E_a m : ℝ) : Prop :=
  D_a = E_a / m

end Phybook.absorbed_dose
