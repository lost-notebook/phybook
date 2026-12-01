module

public import Mathlib
public import physics.classical_mechanics.rotational_motion.rotational_second_law.Formula

@[expose] public section

namespace Phybook.torque_equilibrium

/-- Balanced torques: `sum of all outside torques about an axis = 0`. `tau_j`: outside torque j
about the axis, with its sign (N*m). -/
def formula {n : ℕ} (τ : Fin n → ℝ) : Prop :=
  ∑ j, τ j = 0

/-- Everything the result needs. -/
def assumptions (n : ℕ) (τ : Fin n → ℝ) (I α : ℝ) : Prop :=
  0 < I ∧ α = 0 ∧ Phybook.rotational_second_law.formula (∑ j, τ j) I α

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (n : ℕ) (τ : Fin n → ℝ) (I α : ℝ),
    assumptions n τ I α → formula τ

end Phybook.torque_equilibrium
