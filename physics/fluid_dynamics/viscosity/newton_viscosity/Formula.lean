module

public import Mathlib

@[expose] public section

namespace Phybook.newton_viscosity

/-- Newton's law of viscosity: `tau = mu * v / L`. `tau`: shear stress on the plates (Pa); `mu`:
measured viscosity (Pa*s); `v`: speed of one plate past the other (m/s); `L`: gap between the
plates (m). -/
def formula (τ μ v L : ℝ) : Prop :=
  τ = μ * v / L

end Phybook.newton_viscosity
