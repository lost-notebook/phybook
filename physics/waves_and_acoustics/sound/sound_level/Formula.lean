module

public import Mathlib

@[expose] public section

namespace Phybook.sound_level

/-- Sound intensity level: `beta = 10 * log10(I / I_0)`. `beta`: sound intensity level (dB); `I`:
sound intensity (W/m^2); `I_0`: reference intensity, 10⁻¹² W/m² in air (W/m^2). -/
def formula (β I I_0 : ℝ) : Prop :=
  β = 10 * Real.logb 10 (I / I_0)

end Phybook.sound_level
