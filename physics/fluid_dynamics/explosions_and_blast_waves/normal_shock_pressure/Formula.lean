module

public import Mathlib

@[expose] public section

namespace Phybook.normal_shock_pressure

/-- Pressure jump across a normal shock: `p_2 / p_1 = (2 * gamma * Ma**2 - (gamma - 1)) / (gamma +
1)`. `p_2`: absolute pressure after the shock (Pa); `p_1`: absolute pressure before the shock
(Pa); `gamma`: ratio of specific heats; `Ma`: Mach number of the incoming flow, seen from the
shock. -/
def formula (p_2 p_1 γ Ma : ℝ) : Prop :=
  p_2 / p_1 = (2 * γ * Ma ^ 2 - (γ - 1)) / (γ + 1)

end Phybook.normal_shock_pressure
