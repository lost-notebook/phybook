module

public import Mathlib

@[expose] public section

namespace Phybook.mosfet_saturation

/-- MOSFET current in saturation: `i_D = K * (v_GS - V_T)**2 / 2`. `i_D`: current from drain to
source (A); `K`: measured transistor constant (A/V^2); `v_GS`: voltage from gate to source (V);
`V_T`: measured threshold voltage (V). -/
def formula (i_D K v_GS V_T : ℝ) : Prop :=
  i_D = K * (v_GS - V_T) ^ 2 / 2

end Phybook.mosfet_saturation
