module

public import Mathlib

@[expose] public section

namespace Phybook.sabine_reverberation

/-- Sabine's reverberation formula: `T_60 = k_S * V / A`. `T_60`: time for the sound level to drop
by 60 dB (s); `k_S`: constant, about 0.161 s/m for air at 20 °C (s/m); `V`: room volume (m^3);
`A`: total absorption area (m^2). -/
def formula (T_60 k_S V A : ℝ) : Prop :=
  T_60 = k_S * V / A

end Phybook.sabine_reverberation
