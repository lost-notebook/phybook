module

public import Mathlib

@[expose] public section

namespace Phybook.fractal_dimension

/-- Fractal dimension from box counting: `N = C_0 * eps**(-D)`. `N`: number of boxes needed to cover
the shape; `C_0`: number that doesn't depend on the box size; `eps`: box size, as a fraction of
the shape's whole size; `D`: fractal dimension. -/
def formula (N C_0 ε D : ℝ) : Prop :=
  N = C_0 * ε ^ (-D)

end Phybook.fractal_dimension
