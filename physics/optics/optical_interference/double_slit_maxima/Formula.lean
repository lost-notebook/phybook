module

public import Mathlib

@[expose] public section

namespace Phybook.double_slit_maxima

/-- Bright lines from a double slit: `d * sin(theta) = m * lam`. `d`: distance between the middles
of the slits (m); `theta`: angle from straight ahead (rad); `m`: line number: 0, ±1, ±2, ...;
`lam`: wavelength (m). -/
def formula (d θ m lam : ℝ) : Prop :=
  d * Real.sin θ = m * lam

/-- Everything the result needs. -/
def assumptions (d θ m lam Δ : ℝ) : Prop :=
  Δ = d * Real.sin θ ∧ Δ = m * lam

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (d θ m lam Δ : ℝ),
    assumptions d θ m lam Δ → formula d θ m lam

end Phybook.double_slit_maxima
