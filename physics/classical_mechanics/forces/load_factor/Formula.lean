module

public import Mathlib

@[expose] public section

namespace Phybook.load_factor

/-- Load factor (g-force): `n_z = F_up / W`. `n_z`: vertical load factor, in multiples of g; `F_up`:
total upward force, not counting gravity (N); `W`: size of the weight (N). -/
def formula (n_z F_up W : ℝ) : Prop :=
  n_z = F_up / W

end Phybook.load_factor
