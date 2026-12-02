module

public import Mathlib

@[expose] public section

namespace Phybook.hubble_time

/-- Hubble time: `t_H = 1 / H_0`. `t_H`: Hubble time (s); `H_0`: Hubble constant (1/s). -/
def formula (t_H H_0 : ℝ) : Prop :=
  t_H = 1 / H_0

end Phybook.hubble_time
