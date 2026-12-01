module

public import Mathlib

@[expose] public section

namespace Phybook.fibre_loss

/-- Power loss in an optical fibre: `P = P_0 * 10**(-a_dB * L / 10)`. `P`: optical power after
distance L (W); `P_0`: power entering the fibre (W); `a_dB`: measured loss in decibels for each
metre (dB/m); `L`: fibre length (m). -/
def formula (P P_0 a_dB L : ℝ) : Prop :=
  P = P_0 * (10 : ℝ) ^ (-a_dB * L / 10)

end Phybook.fibre_loss
