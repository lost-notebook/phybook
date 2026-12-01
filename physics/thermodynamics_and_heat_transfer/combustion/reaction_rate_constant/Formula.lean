module

public import Mathlib

@[expose] public section

namespace Phybook.reaction_rate_constant

/-- Reaction speed and temperature (Arrhenius): `k_r = A_r * exp(-E_a / (R * T))`. `k_r`: rate
constant; its units depend on the reaction (varies); `A_r`: measured constant, in the same units
as k_r (varies); `E_a`: measured activation energy (J/mol); `R`: gas constant (J/(mol*K)); `T`:
absolute temperature (K). -/
def formula (k_r A_r E_a R T : ℝ) : Prop :=
  k_r = A_r * Real.exp (-E_a / (R * T))

end Phybook.reaction_rate_constant
