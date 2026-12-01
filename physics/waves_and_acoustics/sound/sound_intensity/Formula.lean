module

public import Mathlib

@[expose] public section

namespace Phybook.sound_intensity

/-- Sound intensity: `I = P / A`. `I`: sound intensity (W/m^2); `P`: sound power passing through the
area (W); `A`: area at right angles to the sound's direction (m^2). -/
def formula (I P A : ℝ) : Prop :=
  I = P / A

end Phybook.sound_intensity
