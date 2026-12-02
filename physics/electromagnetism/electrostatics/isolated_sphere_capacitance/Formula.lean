module

public import Mathlib
public import physics.electromagnetism.electrostatics.capacitance.Formula

@[expose] public section

namespace Phybook.isolated_sphere_capacitance

/-- Capacitance of an isolated sphere: `C = 4 * pi * eps * R`. `C`: capacitance (F); `eps`:
permittivity around the sphere (F/m); `R`: radius (m). In the assumptions, the sphere holds
charge `Q` (C) at voltage `V` (V), measured from far away. -/
def formula (C ε R : ℝ) : Prop :=
  C = 4 * Real.pi * ε * R

/-- Everything the result needs. -/
def assumptions (C ε R Q V : ℝ) : Prop :=
  0 < R ∧ 0 < ε ∧ Q ≠ 0 ∧ V = Q / (4 * Real.pi * ε * R) ∧
    Phybook.capacitance.formula C Q V

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (C ε R Q V : ℝ),
    assumptions C ε R Q V → formula C ε R

end Phybook.isolated_sphere_capacitance
