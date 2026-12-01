module

public import Mathlib

@[expose] public section

namespace Phybook.plasma_beta

/-- Plasma beta: `beta = p / p_B`. `beta`: plasma beta; `p`: total plasma pressure (Pa); `p_B`:
magnetic pressure (Pa). -/
def formula (β p p_B : ℝ) : Prop :=
  β = p / p_B

end Phybook.plasma_beta
