module

public import Mathlib

@[expose] public section

namespace Phybook.schwarzschild_radius

/-- Schwarzschild radius: `R_s = 2 * G * M / c_0**2`. `R_s`: Schwarzschild radius (m); `G`:
gravitational constant (N*m^2/kg^2); `M`: mass (kg); `c_0`: speed of light in empty space (m/s). -/
def formula (R_s G M c_0 : ℝ) : Prop :=
  R_s = 2 * G * M / c_0 ^ 2

end Phybook.schwarzschild_radius
