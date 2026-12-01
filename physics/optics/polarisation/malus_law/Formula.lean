module

public import Mathlib

@[expose] public section

namespace Phybook.malus_law

/-- Malus's law: `I = I_0 * cos(theta)**2`. `I`: intensity after the polariser (W/m^2); `I_0`:
intensity of the polarised light arriving (W/m^2); `theta`: angle between the light's
polarisation and the polariser's axis (rad). -/
def formula (I I_0 θ : ℝ) : Prop :=
  I = I_0 * Real.cos θ ^ 2

/-- Everything the result needs. -/
def assumptions (I I_0 θ E E_0 K : ℝ) : Prop :=
  0 < K ∧ E = E_0 * Real.cos θ ∧ I = K * E ^ 2 ∧ I_0 = K * E_0 ^ 2

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (I I_0 θ E E_0 K : ℝ),
    assumptions I I_0 θ E E_0 K → formula I I_0 θ

end Phybook.malus_law
