module

public import Mathlib

@[expose] public section

namespace Phybook.paschen_law

/-- Paschen voltage for a gas gap: `V_b = B_g * p * d / log(A_g * p * d / log(1 / g_s))`. `V_b`: gas
breakdown voltage (V); `B_g`: measured gas constant (V/(Pa*m)); `p`: gas pressure (Pa); `d`: gap
between electrodes (m); `A_g`: measured gas constant (1/(Pa*m)); `g_s`: average new electrons
released at the electrode for each arriving ion. -/
def formula (V_b B_g p d A_g g_s : ℝ) : Prop :=
  V_b = B_g * p * d / Real.log (A_g * p * d / Real.log (1 / g_s))

end Phybook.paschen_law
