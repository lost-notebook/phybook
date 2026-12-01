module

public import Mathlib

@[expose] public section

namespace Phybook.reynolds_number

/-- Reynolds number for a pipe: `Re = rho * v * D / mu`. `Re`: Reynolds number; `rho`: fluid density
(kg/m^3); `v`: average speed (m/s); `D`: inside diameter of the pipe (m); `mu`: dynamic
viscosity (Pa*s). -/
def formula (Re ρ v D μ : ℝ) : Prop :=
  Re = ρ * v * D / μ

end Phybook.reynolds_number
