module

public import Mathlib

@[expose] public section

namespace Phybook.fluid_pressure

/-- Pressure: `p = F / A`. `p`: pressure (Pa); `F`: force at right angles to the surface (N); `A`:
area of the surface (m^2). -/
def formula (p F A : ℝ) : Prop :=
  p = F / A

end Phybook.fluid_pressure
