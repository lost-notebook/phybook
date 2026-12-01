module

public import Mathlib

@[expose] public section

namespace Phybook.magnetic_susceptibility

/-- Magnetic field in a simple material: `B = (1 + chi) * B_0`. `B`: magnetic field inside the
material (T); `chi`: measured magnetic susceptibility; `B_0`: field the same currents would make
without the material (T). -/
def formula (B χ B_0 : ℝ) : Prop :=
  B = (1 + χ) * B_0

end Phybook.magnetic_susceptibility
