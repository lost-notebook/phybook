module

public import Mathlib

@[expose] public section

namespace Phybook.wave_superposition

/-- Adding waves: `y = y_1 + y_2`. `y`: total displacement (m); `y_1`: displacement from wave 1 (m);
`y_2`: displacement from wave 2 (m). -/
def formula (y y_1 y_2 : ℝ) : Prop :=
  y = y_1 + y_2

end Phybook.wave_superposition
