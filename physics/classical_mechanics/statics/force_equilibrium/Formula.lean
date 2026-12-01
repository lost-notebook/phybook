module

public import Mathlib
public import physics.classical_mechanics.dynamics.newton_second_law.Formula

@[expose] public section

namespace Phybook.force_equilibrium

/-- Balanced forces: `sum of all outside forces along a direction = 0`. `F_j`: outside force j along
the direction, with its sign (N). -/
def formula {n : ℕ} (F : Fin n → ℝ) : Prop :=
  ∑ j, F j = 0

/-- Everything the result needs. -/
def assumptions (n : ℕ) (F : Fin n → ℝ) (m a : ℝ) : Prop :=
  0 < m ∧ a = 0 ∧ Phybook.newton_second_law.formula (∑ j, F j) m a

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (n : ℕ) (F : Fin n → ℝ) (m a : ℝ),
    assumptions n F m a → formula F

end Phybook.force_equilibrium
