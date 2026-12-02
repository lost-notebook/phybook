module

public import Mathlib

@[expose] public section

namespace Phybook.bulk_modulus

/-- Bulk modulus: `dp = -K * dV / V_0`. `dp`: change in pressure on all sides (Pa); `K`: bulk
modulus of the material (Pa); `dV`: change in volume (m^3); `V_0`: starting volume (m^3). -/
def formula (dp K dV V_0 : ℝ) : Prop :=
  dp = -K * dV / V_0

end Phybook.bulk_modulus
