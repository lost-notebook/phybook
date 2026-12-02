module

public import Mathlib

@[expose] public section

namespace Phybook.electroweak_mixing

/-- Electroweak mixing: `g_w * sin(theta_w) = g_e; g_z * cos(theta_w) = g_e`. `g_w`: W coupling;
`g_z`: hypercharge coupling (written g′ in many books); `g_e`: electromagnetic coupling; `θ_w`:
weak mixing angle (rad). All couplings have no unit. -/
def formula (g_w g_z g_e θ_w : ℝ) : Prop :=
  g_w * Real.sin θ_w = g_e ∧ g_z * Real.cos θ_w = g_e

end Phybook.electroweak_mixing
