module

public import Mathlib
public import physics.electromagnetism.magnetism.wire_magnetic_field.Formula
public import physics.electromagnetism.magnetism.magnetic_force_on_wire.Formula

@[expose] public section

namespace Phybook.parallel_wire_force

/-- Force between two parallel wires: `F / l = mu_0 * I_1 * I_2 / (2 * pi * r)`. `F`: size of the
force on a length of one wire (N); `l`: that length of wire (m); `mu_0`: permeability of empty
space (T*m/A); `I_1`: current in the first wire (A); `I_2`: current in the second wire (A); `r`:
distance between the wires (m). -/
def formula (F l μ_0 I_1 I_2 r : ℝ) : Prop :=
  F / l = μ_0 * I_1 * I_2 / (2 * Real.pi * r)

/-- Everything the result needs. -/
def assumptions (F l μ_0 I_1 I_2 r B : ℝ) : Prop :=
  0 < l ∧ 0 < r ∧ Phybook.wire_magnetic_field.formula B μ_0 I_1 r ∧
    Phybook.magnetic_force_on_wire.formula F I_2 l B (Real.pi / 2)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (F l μ_0 I_1 I_2 r B : ℝ),
    assumptions F l μ_0 I_1 I_2 r B → formula F l μ_0 I_1 I_2 r

end Phybook.parallel_wire_force
