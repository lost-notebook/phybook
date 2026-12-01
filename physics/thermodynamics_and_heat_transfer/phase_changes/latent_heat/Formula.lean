module

public import Mathlib

@[expose] public section

namespace Phybook.latent_heat

/-- Latent heat: `Q = m * L`. `Q`: size of the heat added or released (J); `m`: mass that changes
state (kg); `L`: measured latent heat (J/kg). -/
def formula (Q m L : ℝ) : Prop :=
  Q = m * L

end Phybook.latent_heat
