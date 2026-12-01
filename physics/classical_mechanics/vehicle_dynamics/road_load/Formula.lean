module

public import Mathlib
public import physics.classical_mechanics.statics.force_equilibrium.Formula

@[expose] public section

namespace Phybook.road_load

/-- Force needed at a steady speed: `F = F_d + F_rr + W_par`. `F`: driving force needed (N); `F_d`:
size of the air drag (N); `F_rr`: size of the rolling resistance (N); `W_par`: part of the
weight acting down the road, negative when driving downhill (N). -/
def formula (F F_d F_rr W_par : ℝ) : Prop :=
  F = F_d + F_rr + W_par

/-- Everything the result needs. -/
def assumptions (F F_d F_rr W_par : ℝ) : Prop :=
  Phybook.force_equilibrium.formula ![F, -F_d, -F_rr, -W_par]

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (F F_d F_rr W_par : ℝ),
    assumptions F F_d F_rr W_par → formula F F_d F_rr W_par

end Phybook.road_load
