module

public import Mathlib

@[expose] public section

namespace Phybook.combustion_efficiency

/-- Combustion efficiency: `eta_c = Q_r / Q_max`. `eta_c`: combustion efficiency, where 1 is 100%;
`Q_r`: heat actually released (J); `Q_max`: heat from complete burning of the same fuel (J). -/
def formula (η_c Q_r Q_max : ℝ) : Prop :=
  η_c = Q_r / Q_max

end Phybook.combustion_efficiency
