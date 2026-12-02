module

public import Mathlib

@[expose] public section

namespace Phybook.seismic_moment

/-- Seismic moment of an earthquake: `M_0 = mu * A * D`. `M_0`: seismic moment (N*m); `mu`: shear
modulus of the rock at the fault (Pa); `A`: area of the fault that slipped (m^2); `D`: average
slip across that area (m). -/
def formula (M_0 μ A D : ℝ) : Prop :=
  M_0 = μ * A * D

end Phybook.seismic_moment
