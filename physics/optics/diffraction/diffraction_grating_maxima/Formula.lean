module

public import Mathlib

@[expose] public section

namespace Phybook.diffraction_grating_maxima

/-- Bright lines from a diffraction grating: `d * sin(theta) = m * lam`. `d`: distance between the
middles of neighbouring slits (m); `theta`: angle from straight ahead (rad); `m`: line number:
0, ±1, ±2, ...; `lam`: wavelength (m). -/
def formula (d θ m lam : ℝ) : Prop :=
  d * Real.sin θ = m * lam

/-- Everything the result needs. -/
def assumptions (d θ m lam Δ : ℝ) : Prop :=
  Δ = d * Real.sin θ ∧ Δ = m * lam

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (d θ m lam Δ : ℝ),
    assumptions d θ m lam Δ → formula d θ m lam

end Phybook.diffraction_grating_maxima
