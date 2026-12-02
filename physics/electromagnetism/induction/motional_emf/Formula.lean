module

public import Mathlib
public import physics.electromagnetism.magnetism.magnetic_force_on_charge.Formula

@[expose] public section

namespace Phybook.motional_emf

/-- Motional EMF: `emf = B * l * v`. `emf`: size of the voltage (V); `B`: size of the magnetic
field (T); `l`: rod length (m); `v`: rod speed (m/s). In the assumptions, each charge `q` (C)
in the rod feels magnetic force `F` (N) along the rod, and the voltage is the work done on each
charge across the rod's length. -/
def formula (emf B l v : ℝ) : Prop :=
  emf = B * l * v

/-- Everything the result needs. -/
def assumptions (emf B l v q F : ℝ) : Prop :=
  0 < q ∧ Phybook.magnetic_force_on_charge.formula F q v B (Real.pi / 2) ∧ emf = F * l / q

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (emf B l v q F : ℝ),
    assumptions emf B l v q F → formula emf B l v

end Phybook.motional_emf
