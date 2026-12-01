module

public import Mathlib

@[expose] public section

namespace Phybook.specific_heat

/-- Heat needed to change temperature: `Q = m * c * dT`. `Q`: heat added (J); `m`: mass (kg); `c`:
measured specific heat (J/(kg*K)); `dT`: change in temperature (K). -/
def formula (Q m c ΔT : ℝ) : Prop :=
  Q = m * c * ΔT

end Phybook.specific_heat
