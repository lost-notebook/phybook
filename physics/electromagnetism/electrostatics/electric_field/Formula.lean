module

public import Mathlib

@[expose] public section

namespace Phybook.electric_field

/-- Electric field: `E = F / q`. `E`: electric field along one direction (N/C); `F`: electric force
on the test charge along that direction (N); `q`: test charge (C). -/
def formula (E F q : ℝ) : Prop :=
  E = F / q

end Phybook.electric_field
