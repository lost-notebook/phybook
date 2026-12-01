module

public import Mathlib

@[expose] public section

namespace Phybook.single_slit_minima

/-- Dark lines from a single slit: `a * sin(theta) = m * lam`. `a`: slit width (m); `theta`: angle
from straight ahead (rad); `m`: dark line number: ±1, ±2, ..., but not 0; `lam`: wavelength (m). -/
def formula (a θ m lam : ℝ) : Prop :=
  a * Real.sin θ = m * lam

/-- Everything the result needs. -/
def assumptions (a θ m lam : ℝ) : Prop :=
  m ≠ 0 ∧ a / (2 * m) * Real.sin θ = lam / 2

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (a θ m lam : ℝ),
    assumptions a θ m lam → formula a θ m lam

end Phybook.single_slit_minima
