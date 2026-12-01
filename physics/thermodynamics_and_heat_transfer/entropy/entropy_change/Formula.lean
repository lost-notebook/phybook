module

public import Mathlib

@[expose] public section

namespace Phybook.entropy_change

/-- Entropy change at constant temperature: `dS = Q / T`. `dS`: entropy change of the system (J/K);
`Q`: heat added to the system reversibly (J); `T`: constant absolute temperature (K). -/
def formula (ΔS Q T : ℝ) : Prop :=
  ΔS = Q / T

end Phybook.entropy_change
