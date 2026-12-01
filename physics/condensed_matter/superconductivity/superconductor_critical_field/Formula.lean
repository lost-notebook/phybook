module

public import Mathlib

@[expose] public section

namespace Phybook.superconductor_critical_field

/-- Critical field of a type-I superconductor: `B_c = B_c0 * (1 - (T / T_c)**2)`. `B_c`: critical
field at temperature T (T); `B_c0`: measured critical field at absolute zero (T); `T`: absolute
temperature (K); `T_c`: critical temperature without a magnetic field (K). -/
def formula (B_c B_c0 T T_c : ℝ) : Prop :=
  B_c = B_c0 * (1 - (T / T_c) ^ 2)

end Phybook.superconductor_critical_field
