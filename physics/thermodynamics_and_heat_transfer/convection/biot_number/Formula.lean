module

public import Mathlib

@[expose] public section

namespace Phybook.biot_number

/-- Biot number: `Bi = h * L_c / k_s`. `Bi`: Biot number; `h`: convection coefficient (W/(m^2*K));
`L_c`: the object's volume divided by its surface area (m); `k_s`: thermal conductivity of the
solid (W/(m*K)). -/
def formula (Bi h L_c k_s : ℝ) : Prop :=
  Bi = h * L_c / k_s

end Phybook.biot_number
