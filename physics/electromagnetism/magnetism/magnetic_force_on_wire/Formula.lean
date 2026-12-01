module

public import Mathlib
public import physics.electromagnetism.circuits.electric_current.Formula
public import physics.electromagnetism.magnetism.magnetic_force_on_charge.Formula

@[expose] public section

namespace Phybook.magnetic_force_on_wire

/-- Magnetic force on a wire: `F = i * L * B * sin(theta)`. `F`: size of the magnetic force (N);
`i`: current (A); `L`: length of wire in the field (m); `B`: size of the magnetic field (T);
`theta`: angle between the current and the magnetic field (rad). -/
def formula (F i L B θ : ℝ) : Prop :=
  F = i * L * B * Real.sin θ

/-- Everything the result needs. -/
def assumptions (F i L B θ N q v f Δt : ℝ) : Prop :=
  0 < Δt ∧ 0 < L ∧ 0 < N ∧ v = L / Δt ∧ Phybook.electric_current.formula i (N * q) Δt ∧
    Phybook.magnetic_force_on_charge.formula f q v B θ ∧ F = N * f

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (F i L B θ N q v f Δt : ℝ),
    assumptions F i L B θ N q v f Δt → formula F i L B θ

end Phybook.magnetic_force_on_wire
