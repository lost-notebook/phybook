module

public import Mathlib

@[expose] public section

namespace Phybook.scale_factor_redshift

/-- Redshift from the expansion of space: `1 + z = a_o / a_e`. `z`: cosmological redshift; `a_o`:
scale factor when the light is seen; `a_e`: scale factor when the light was sent out. -/
def formula (z a_o a_e : ℝ) : Prop :=
  1 + z = a_o / a_e

end Phybook.scale_factor_redshift
