module

public import Mathlib

@[expose] public section

namespace Phybook.bragg_law

/-- Bragg's law: `2 * d * sin(theta) = m * lam`. `d`: distance between layers of atoms (m); `theta`:
angle between the beam and the layers (rad); `m`: whole number: 1, 2, 3, ...; `lam`: wavelength
(m). -/
def formula (d θ m lam : ℝ) : Prop :=
  2 * d * Real.sin θ = m * lam

/-- Everything the result needs. -/
def assumptions (d θ m lam Δ : ℝ) : Prop :=
  0 < d ∧ 0 < lam ∧ Δ = d * Real.sin θ + d * Real.sin θ ∧ Δ = m * lam

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (d θ m lam Δ : ℝ),
    assumptions d θ m lam Δ → formula d θ m lam

end Phybook.bragg_law
