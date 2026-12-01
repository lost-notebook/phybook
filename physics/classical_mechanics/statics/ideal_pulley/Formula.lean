module

public import Mathlib
public import physics.classical_mechanics.statics.force_equilibrium.Formula

@[expose] public section

namespace Phybook.ideal_pulley

/-- Ideal pulley system: `F = W / n`. `F`: pull on the rope (N); `W`: load, including the moving
pulley (N); `n`: number of rope sections supporting the load. -/
def formula (F W n : ℝ) : Prop :=
  F = W / n

/-- Everything the result needs. -/
def assumptions (F W n : ℝ) : Prop :=
  0 < n ∧ Phybook.force_equilibrium.formula ![n * F, -W]

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (F W n : ℝ),
    assumptions F W n → formula F W n

end Phybook.ideal_pulley
