module

public import Mathlib
public import physics.electromagnetism.electrostatics.capacitance.Formula

@[expose] public section

namespace Phybook.capacitor_energy

/-- Energy stored in a capacitor: `U = C * V**2 / 2`. `U`: stored energy (J); `C`: capacitance (F);
`V`: voltage between the plates (V). -/
def formula (U C V : ℝ) : Prop :=
  U = C * V ^ 2 / 2

/-- Everything the result needs. -/
def assumptions (U C V Q : ℝ) : Prop :=
  0 < C ∧ 0 < V ∧ Phybook.capacitance.formula C Q V ∧ U = ∫ q in (0 : ℝ)..Q, q / C

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (U C V Q : ℝ),
    assumptions U C V Q → formula U C V

end Phybook.capacitor_energy
