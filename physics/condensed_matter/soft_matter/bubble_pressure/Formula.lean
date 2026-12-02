module

public import Mathlib

@[expose] public section

namespace Phybook.bubble_pressure

/-- Pressure inside a soap bubble: `P = 4 * gamma / r`. `P`: pressure inside the bubble above the
outside pressure (Pa); `gamma`: surface tension of the film (N/m); `r`: radius of the bubble
(m). -/
def formula (P γ r : ℝ) : Prop :=
  P = 4 * γ / r

end Phybook.bubble_pressure
