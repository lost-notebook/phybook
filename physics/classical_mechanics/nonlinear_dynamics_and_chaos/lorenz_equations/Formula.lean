module

public import Mathlib

@[expose] public section

namespace Phybook.lorenz_equations

/-- Lorenz equations: `dX_dt = -P * X + P * Y; dY_dt = -Y + r * X - X * Z; dZ_dt = -b * Z + X * Y`.
`dX`, `dY`, `dZ`: rates of change of `X`, `Y` and `Z` in scaled time; `X`: strength of the
convection rolls; `Y`: temperature difference between rising and falling fluid; `Z`: change in
the temperature profile; `P`: Prandtl number; `r`: scaled heating strength; `b`: number set by
the cell shape. All have no unit. -/
def formula (dX dY dZ X Y Z P r b : ℝ) : Prop :=
  dX = -P * X + P * Y ∧ dY = -Y + r * X - X * Z ∧ dZ = -b * Z + X * Y

end Phybook.lorenz_equations
