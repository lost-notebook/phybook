module

public import Mathlib

@[expose] public section

namespace Phybook.decay_width

/-- Decay width of an unstable particle: `Gamma = hbar / tau`. `Gamma`: decay width, the spread in
the particle's energy (J); `hbar`: reduced Planck constant (J*s); `tau`: mean lifetime (s). -/
def formula (Γ ħ τ : ℝ) : Prop :=
  Γ = ħ / τ

end Phybook.decay_width
