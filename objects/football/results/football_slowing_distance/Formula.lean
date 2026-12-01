module

public import Mathlib
public import physics.classical_mechanics.ballistics.drag_speed_loss.Formula

@[expose] public section

namespace Phybook.football_slowing_distance

/-- Football: distance to slow down: `x = (2 * B / rho) * log(v_0 / v)`. `x`: distance through the
air (m); `B`: ballistic coefficient (kg/m^2); `rho`: air density (kg/m^3); `v_0`: starting speed
(m/s); `v`: final speed (m/s). -/
def formula (x B ρ v_0 v : ℝ) : Prop :=
  x = 2 * B / ρ * Real.log (v_0 / v)

/-- Everything the result needs. -/
def assumptions (x B ρ v_0 v : ℝ) : Prop :=
  0 < B ∧ 0 < ρ ∧ 0 < v_0 ∧ Phybook.drag_speed_loss.formula v v_0 ρ x B

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (x B ρ v_0 v : ℝ),
    assumptions x B ρ v_0 v → formula x B ρ v_0 v

end Phybook.football_slowing_distance
