module

public import Mathlib

@[expose] public section

namespace Phybook.archard_wear

/-- Sliding wear (Archard): `V_w = K_w * N * s / (3 * H)`. `V_w`: volume worn away (m^3); `K_w`:
measured wear coefficient; `N`: normal force (N); `s`: sliding distance (m); `H`: hardness of
the surface being worn (Pa). -/
def formula (V_w K_w N s H : ℝ) : Prop :=
  V_w = K_w * N * s / (3 * H)

end Phybook.archard_wear
