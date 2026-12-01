module

public import Mathlib

@[expose] public section

namespace Phybook.pipe_pressure_loss

/-- Pressure loss in a pipe (Darcy–Weisbach): `dp = f_D * (L / D) * rho * v**2 / 2`. `dp`: pressure
lost to friction (Pa); `f_D`: Darcy friction factor; `L`: pipe length (m); `D`: inside diameter
of the pipe (m); `rho`: fluid density (kg/m^3); `v`: average speed (m/s). -/
def formula (Δp f_D L D ρ v : ℝ) : Prop :=
  Δp = f_D * (L / D) * ρ * v ^ 2 / 2

end Phybook.pipe_pressure_loss
