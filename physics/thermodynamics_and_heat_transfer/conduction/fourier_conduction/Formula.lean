module

public import Mathlib

@[expose] public section

namespace Phybook.fourier_conduction

/-- Fourier's law for a flat wall: `q = k * A * (T_1 - T_2) / L`. `q`: heat flow from side 1 to side
2 (W); `k`: measured thermal conductivity (W/(m*K)); `A`: area of the wall (m^2); `T_1`:
temperature of side 1 (K); `T_2`: temperature of side 2 (K); `L`: thickness of the wall (m). -/
def formula (q k A T_1 T_2 L : ℝ) : Prop :=
  q = k * A * (T_1 - T_2) / L

end Phybook.fourier_conduction
