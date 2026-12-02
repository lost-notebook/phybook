module

public import Mathlib

@[expose] public section

namespace Phybook.em_wave_intensity

/-- Intensity of a plane wave: `I = c * eps_0 * E_0**2 / 2`. `I`: average power per area (W/m^2);
`c`: wave speed (m/s); `eps_0`: permittivity of empty space (F/m); `E_0`: largest electric field
(V/m). In the assumptions, `u` is the average energy per volume (J/m^3). -/
def formula (I c ε_0 E_0 : ℝ) : Prop :=
  I = c * ε_0 * E_0 ^ 2 / 2

/-- Everything the result needs. -/
def assumptions (I c ε_0 E_0 u : ℝ) : Prop :=
  0 < c ∧ 0 < ε_0 ∧ u = ε_0 * E_0 ^ 2 / 2 ∧ I = u * c

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (I c ε_0 E_0 u : ℝ),
    assumptions I c ε_0 E_0 u → formula I c ε_0 E_0

end Phybook.em_wave_intensity
