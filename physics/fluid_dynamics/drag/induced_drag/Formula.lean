module

public import Mathlib

@[expose] public section

namespace Phybook.induced_drag

/-- Induced drag coefficient: `C_Di = C_L**2 / (pi * AR * e)`. `C_Di`: induced drag coefficient;
`C_L`: lift coefficient; `AR`: aspect ratio, which is wingspan squared divided by wing area;
`e`: wing efficiency factor. -/
def formula (C_Di C_L AR e : ℝ) : Prop :=
  C_Di = C_L ^ 2 / (Real.pi * AR * e)

end Phybook.induced_drag
