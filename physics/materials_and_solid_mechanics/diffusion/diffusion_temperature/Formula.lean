module

public import Mathlib

@[expose] public section

namespace Phybook.diffusion_temperature

/-- Diffusion and temperature: `D = D_0 * exp(-Q / (R * T))`. `D`: diffusion coefficient (m^2/s);
`D_0`: measured constant (m^2/s); `Q`: measured activation energy (J/mol); `R`: gas constant
(J/(mol*K)); `T`: absolute temperature (K). -/
def formula (D D_0 Q R T : ℝ) : Prop :=
  D = D_0 * Real.exp (-Q / (R * T))

end Phybook.diffusion_temperature
