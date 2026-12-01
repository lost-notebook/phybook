module

public import Mathlib
public import physics.electromagnetism.electrostatics.uniform_field_voltage.Formula
public import physics.electromagnetism.electrostatics.capacitance.Formula

@[expose] public section

namespace Phybook.parallel_plate_capacitor

/-- Parallel-plate capacitor: `C = eps * A / d`. `C`: capacitance (F); `eps`: permittivity of the
material between the plates (F/m); `A`: area of one plate (m^2); `d`: distance between the
plates (m). -/
def formula (C ε A d : ℝ) : Prop :=
  C = ε * A / d

/-- Everything the result needs. -/
def assumptions (C ε A d Q V E : ℝ) : Prop :=
  0 < ε ∧ 0 < A ∧ 0 < d ∧ 0 < Q ∧ E = Q / (ε * A) ∧
    Phybook.uniform_field_voltage.formula V E d ∧ Phybook.capacitance.formula C Q V

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (C ε A d Q V E : ℝ),
    assumptions C ε A d Q V E → formula C ε A d

end Phybook.parallel_plate_capacitor
