module

public import Mathlib

@[expose] public section

namespace Phybook.equivalent_dose

/-- Equivalent dose: `H_T = w_R * D_T`. `H_T`: equivalent dose to a tissue (Sv); `w_R`: radiation
weighting factor; `D_T`: average absorbed dose in the tissue (Gy). -/
def formula (H_T w_R D_T : ℝ) : Prop :=
  H_T = w_R * D_T

end Phybook.equivalent_dose
