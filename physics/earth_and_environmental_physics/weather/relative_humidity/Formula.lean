module

public import Mathlib

@[expose] public section

namespace Phybook.relative_humidity

/-- Relative humidity: `RH = e / e_s`. `RH`: relative humidity, where 1 is 100%; `e`: actual
pressure of the water vapour (Pa); `e_s`: saturation vapour pressure at the same temperature
(Pa). -/
def formula (RH e e_s : ℝ) : Prop :=
  RH = e / e_s

end Phybook.relative_humidity
