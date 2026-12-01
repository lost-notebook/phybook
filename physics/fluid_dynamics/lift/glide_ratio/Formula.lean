module

public import Mathlib
public import physics.classical_mechanics.forces.weight_on_slope.Formula
public import physics.classical_mechanics.dynamics.newton_second_law.Formula

@[expose] public section

namespace Phybook.glide_ratio

/-- Steady glide: `d / h = L / F_d`. `d`: horizontal distance travelled through the air (m); `h`:
height lost (m); `L`: size of the lift (N); `F_d`: size of the drag (N). -/
def formula (d h L F_d : ℝ) : Prop :=
  d / h = L / F_d

/-- Everything the result needs. -/
def assumptions (d h L F_d W W_par W_perp γ m a : ℝ) : Prop :=
  0 < W ∧ 0 < m ∧ 0 < h ∧ 0 < F_d ∧ a = 0 ∧ h * Real.cos γ = d * Real.sin γ ∧
    Phybook.weight_on_slope.formula W_par W_perp W γ ∧
    Phybook.newton_second_law.formula (W_par - F_d) m a ∧
    Phybook.newton_second_law.formula (L - W_perp) m a

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (d h L F_d W W_par W_perp γ m a : ℝ),
    assumptions d h L F_d W W_par W_perp γ m a → formula d h L F_d

end Phybook.glide_ratio
