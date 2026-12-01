module

public import Mathlib

@[expose] public section

namespace Phybook.drag_speed_loss

/-- Speed lost to drag over distance: `v = v_0 * exp(-rho * x / (2 * B))`. `v`: speed after distance
x (m/s); `v_0`: starting speed (m/s); `rho`: air density (kg/m^3); `x`: distance travelled
through the air (m); `B`: ballistic coefficient (kg/m^2). -/
def formula (v v_0 ρ x B : ℝ) : Prop :=
  v = v_0 * Real.exp (-ρ * x / (2 * B))

/-- Everything the result needs. -/
def assumptions (v v_0 ρ x B k : ℝ) (y : ℝ → ℝ) : Prop :=
  0 < B ∧ k = ρ / (2 * B) ∧ (∀ s, HasDerivAt y (-(k * y s)) s) ∧ y 0 = v_0 ∧ v = y x

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v v_0 ρ x B k : ℝ) (y : ℝ → ℝ),
    assumptions v v_0 ρ x B k y → formula v v_0 ρ x B

end Phybook.drag_speed_loss
