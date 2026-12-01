module

public import Mathlib

@[expose] public section

namespace Phybook.basquin_fatigue

/-- Fatigue life (Basquin): `sigma_a * N_f**b = C_1`. `sigma_a`: size of the repeated stress, from
the middle to its peak (Pa); `N_f`: number of cycles before failure; `b`: measured constant;
`C_1`: measured constant (Pa). -/
def formula (σ_a N_f b C_1 : ℝ) : Prop :=
  σ_a * N_f ^ b = C_1

end Phybook.basquin_fatigue
