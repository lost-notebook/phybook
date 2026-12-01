module

public import Mathlib

@[expose] public section

namespace Phybook.refrigerator_performance

/-- Refrigerator performance (COP): `COP = Q_c / W`. `COP`: coefficient of performance; `Q_c`: heat
taken from the cold space (J); `W`: work put into the refrigerator (J). -/
def formula (COP Q_c W : ℝ) : Prop :=
  COP = Q_c / W

end Phybook.refrigerator_performance
