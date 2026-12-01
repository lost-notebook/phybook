module

public import Mathlib

@[expose] public section

namespace Phybook.hertz_peak_pressure

/-- Highest pressure in a round Hertz contact: `p_max = 3 * F / (2 * pi * a**2)`. `p_max`: highest
contact pressure (Pa); `F`: force pressing the surfaces together (N); `a`: radius of the contact
area (m). -/
def formula (p_max F a : ℝ) : Prop :=
  p_max = 3 * F / (2 * Real.pi * a ^ 2)

/-- Everything the result needs. -/
def assumptions (p_max F a : ℝ) : Prop :=
  0 < a ∧ F = ∫ r in (0 : ℝ)..a, p_max * Real.sqrt (1 - r ^ 2 / a ^ 2) * (2 * Real.pi * r)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (p_max F a : ℝ),
    assumptions p_max F a → formula p_max F a

end Phybook.hertz_peak_pressure
