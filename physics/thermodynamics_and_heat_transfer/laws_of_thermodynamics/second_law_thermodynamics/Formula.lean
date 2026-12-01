module

public import Mathlib

@[expose] public section

namespace Phybook.second_law_thermodynamics

/-- Second law of thermodynamics: `dS_total >= 0`. `dS_total`: total entropy change of an isolated
system (J/K). -/
def formula (ΔS_total : ℝ) : Prop :=
  0 ≤ ΔS_total

end Phybook.second_law_thermodynamics
