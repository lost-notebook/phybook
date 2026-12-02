module

public import Mathlib

@[expose] public section

namespace Phybook.stokes_law

/-- Drag on a small, slow sphere (Stokes's law): `F_s = 6 * pi * r * eta * v`. `F_s`: drag force
(N); `r`: radius of the sphere (m); `eta`: viscosity of the fluid (Pa*s); `v`: speed of the
sphere through the fluid (m/s). -/
def formula (F_s r η v : ℝ) : Prop :=
  F_s = 6 * Real.pi * r * η * v

end Phybook.stokes_law
