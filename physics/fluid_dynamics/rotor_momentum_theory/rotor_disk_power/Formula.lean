module

public import Mathlib

@[expose] public section

namespace Phybook.rotor_disk_power

/-- Ideal rotor power: `P = T * v_i`. `P`: ideal power given to the air (W); `T`: thrust (N); `v_i`:
air speed through the rotor disk (m/s). -/
def formula (P T v_i : ℝ) : Prop :=
  P = T * v_i

end Phybook.rotor_disk_power
