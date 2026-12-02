module

public import Mathlib

@[expose] public section

namespace Phybook.radiation_pressure

/-- Radiation pressure on an absorber: `p = I / c`. `p`: average pressure (Pa); `I`: intensity
(W/m^2); `c`: speed of light (m/s). In the assumptions, `u` is the average energy per volume
(J/m^3), which equals the pressure for an absorber. -/
def formula (p I c : ℝ) : Prop :=
  p = I / c

/-- Everything the result needs. -/
def assumptions (p I c u : ℝ) : Prop :=
  0 < c ∧ p = u ∧ I = u * c

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (p I c u : ℝ),
    assumptions p I c u → formula p I c

end Phybook.radiation_pressure
