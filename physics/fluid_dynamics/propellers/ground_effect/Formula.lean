module

public import Mathlib

@[expose] public section

namespace Phybook.ground_effect

/-- Rotor ground effect (Cheeseman–Bennett): `T_g = T / (1 - (R / (4 * z))**2)`. `T_g`: thrust near
the ground (N); `T`: thrust away from the ground at the same power (N); `R`: rotor radius (m);
`z`: rotor height above the ground (m). -/
def formula (T_g T R z : ℝ) : Prop :=
  T_g = T / (1 - (R / (4 * z)) ^ 2)

end Phybook.ground_effect
