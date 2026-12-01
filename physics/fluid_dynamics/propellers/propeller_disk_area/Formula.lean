module

public import Mathlib

@[expose] public section

namespace Phybook.propeller_disk_area

/-- Propeller disk area: `A = pi * D**2 / 4`. `A`: area of the circle swept by the propeller (m^2);
`D`: propeller diameter (m). -/
def formula (A D : ℝ) : Prop :=
  A = Real.pi * D ^ 2 / 4

end Phybook.propeller_disk_area
