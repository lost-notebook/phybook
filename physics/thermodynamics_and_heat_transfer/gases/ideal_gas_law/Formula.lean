module

public import Mathlib

@[expose] public section

namespace Phybook.ideal_gas_law

/-- Ideal gas law: `p * V = n * R * T`. `p`: absolute pressure (Pa); `V`: volume (m^3); `n`: amount
of gas (mol); `R`: gas constant (J/(mol*K)); `T`: absolute temperature (K). -/
def formula (p V n R T : ℝ) : Prop :=
  p * V = n * R * T

end Phybook.ideal_gas_law
