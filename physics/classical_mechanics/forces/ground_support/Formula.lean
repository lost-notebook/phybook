module

public import Mathlib
public import physics.classical_mechanics.dynamics.newton_second_law.Formula

@[expose] public section

namespace Phybook.ground_support

/-- Ground support: `N = W - T`. `N`: upward push from the ground (N); `W`: size of the weight (N);
`T`: upward thrust (N). -/
def formula (N W T : ℝ) : Prop :=
  N = W - T

/-- Everything the result needs. -/
def assumptions (N W T m a : ℝ) : Prop :=
  0 < m ∧ 0 ≤ T ∧ T ≤ W ∧ a = 0 ∧
    Phybook.newton_second_law.formula (N + T - W) m a

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (N W T m a : ℝ),
    assumptions N W T m a → formula N W T

end Phybook.ground_support
