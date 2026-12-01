module

public import Mathlib
public import physics.classical_mechanics.statics.force_equilibrium.Formula

@[expose] public section

namespace Phybook.drone_rotor_thrust

/-- Drone: thrust from each propeller: `T_r = W / 4`. `T_r`: thrust from each propeller (N); `W`:
total weight (N). -/
def formula (T_r W : ℝ) : Prop :=
  T_r = W / 4

/-- Everything the result needs. -/
def assumptions (T_r W : ℝ) : Prop :=
  Phybook.force_equilibrium.formula ![T_r, T_r, T_r, T_r, -W]

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (T_r W : ℝ),
    assumptions T_r W → formula T_r W

end Phybook.drone_rotor_thrust
