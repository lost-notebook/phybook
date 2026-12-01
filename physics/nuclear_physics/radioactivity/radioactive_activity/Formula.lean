module

public import Mathlib

@[expose] public section

namespace Phybook.radioactive_activity

/-- Radioactive activity: `A_c = lam * N`. `A_c`: average number of decays each second (Bq); `lam`:
decay constant (1/s); `N`: number of unstable nuclei. -/
def formula (A_c lam N : ℝ) : Prop :=
  A_c = lam * N

end Phybook.radioactive_activity
