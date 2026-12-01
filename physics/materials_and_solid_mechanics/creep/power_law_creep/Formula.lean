module

public import Mathlib

@[expose] public section

namespace Phybook.power_law_creep

/-- Power-law creep: `rate = A_c * sigma**n_c * exp(-Q / (R * T))`. `rate`: steady creep strain rate
(1/s); `A_c`: measured constant; its units depend on n_c (varies); `sigma`: stress (Pa); `n_c`:
measured stress exponent; `Q`: measured activation energy (J/mol); `R`: gas constant
(J/(mol*K)); `T`: absolute temperature (K). -/
def formula (rate A_c σ n_c Q R T : ℝ) : Prop :=
  rate = A_c * σ ^ n_c * Real.exp (-Q / (R * T))

end Phybook.power_law_creep
