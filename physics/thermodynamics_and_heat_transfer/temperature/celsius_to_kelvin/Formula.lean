module

public import Mathlib

@[expose] public section

namespace Phybook.celsius_to_kelvin

/-- Celsius to kelvin: `T_K = T_C + 273.15`. `T_K`: temperature in kelvin (K); `T_C`: temperature in
degrees Celsius (degC). -/
def formula (T_K T_C : ℝ) : Prop :=
  T_K = T_C + 273.15

end Phybook.celsius_to_kelvin
