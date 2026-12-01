module

public import Mathlib
public import physics.classical_mechanics.statics.force_equilibrium.Formula

@[expose] public section

namespace Phybook.truss_joint

/-- Two equal bars holding a load: `F = W / (2 * sin(theta))`. `F`: size of the force in each bar
(N); `W`: load pulling down on the joint (N); `theta`: angle of each bar above horizontal (rad). -/
def formula (F W θ : ℝ) : Prop :=
  F = W / (2 * Real.sin θ)

/-- Everything the result needs. -/
def assumptions (F W θ : ℝ) : Prop :=
  0 < Real.sin θ ∧ Phybook.force_equilibrium.formula ![F * Real.sin θ, F * Real.sin θ, -W]

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (F W θ : ℝ),
    assumptions F W θ → formula F W θ

end Phybook.truss_joint
