module

public import Mathlib

@[expose] public section

namespace Phybook.mach_number

/-- Mach number: `Ma = v / c`. `Ma`: Mach number; `v`: speed relative to the air (m/s); `c`: speed
of sound in the same air (m/s). -/
def formula (Ma v c : ℝ) : Prop :=
  Ma = v / c

end Phybook.mach_number
