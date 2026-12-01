module

public import Mathlib

@[expose] public section

namespace Phybook.lorentz_transformation

/-- Lorentz transformation: `x = gam * (x_p + v * t_p); t = gam * (t_p + v * x_p / c_0**2)`. `x`:
position in frame S (m); `gam`: Lorentz factor; `x_p`: position in moving frame S' (m); `v`:
velocity of S' relative to S (m/s); `t_p`: time in moving frame S' (s); `t`: time in frame S
(s); `c_0`: speed of light in empty space (m/s). -/
def formula (x γ x_p v t_p t c_0 : ℝ) : Prop :=
  x = γ * (x_p + v * t_p) ∧ t = γ * (t_p + v * x_p / c_0 ^ 2)

end Phybook.lorentz_transformation
