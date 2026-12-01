module

public import Mathlib

@[expose] public section

namespace Phybook.figure_of_merit

/-- Rotor figure of merit: `FM = P_i / P_s`. `FM`: figure of merit; `P_i`: ideal hover power for the
same thrust, air density and rotor disk area (W); `P_s`: measured rotor shaft power (W). -/
def formula (FM P_i P_s : ℝ) : Prop :=
  FM = P_i / P_s

end Phybook.figure_of_merit
