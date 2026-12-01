module

public import Mathlib

@[expose] public section

namespace Phybook.newton_convection

/-- Convection (Newton's law of cooling): `q = h * A * (T_s - T_f)`. `q`: heat flow from the surface
to the fluid (W); `h`: measured convection coefficient (W/(m^2*K)); `A`: surface area (m^2);
`T_s`: surface temperature (K); `T_f`: fluid temperature away from the surface (K). -/
def formula (q h A T_s T_f : ℝ) : Prop :=
  q = h * A * (T_s - T_f)

end Phybook.newton_convection
