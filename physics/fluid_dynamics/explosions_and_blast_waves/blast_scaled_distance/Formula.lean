module

public import Mathlib

@[expose] public section

namespace Phybook.blast_scaled_distance

/-- Scaled distance for blast safety: `Z = R / W**(1/3)`. `Z`: scaled distance (m/kg^(1/3)); `R`:
distance from the blast (m); `W`: equivalent reference mass, as defined by the data (kg). -/
def formula (Z R W : ℝ) : Prop :=
  Z = R / W ^ (1 / 3 : ℝ)

end Phybook.blast_scaled_distance
