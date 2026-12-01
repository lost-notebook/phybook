module

public import Mathlib

@[expose] public section

namespace Phybook.walking_froude_number

/-- Walking Froude number: `Fr = v**2 / (g * L)`. `Fr`: Froude number for walking; `v`: walking
speed (m/s); `g`: strength of gravity (m/s^2); `L`: leg length (m). -/
def formula (Fr v g L : ℝ) : Prop :=
  Fr = v ^ 2 / (g * L)

end Phybook.walking_froude_number
