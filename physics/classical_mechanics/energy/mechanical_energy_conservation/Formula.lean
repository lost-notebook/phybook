module

public import Mathlib
public import physics.classical_mechanics.energy.work_energy_theorem.Formula
public import physics.classical_mechanics.energy.conservative_work.Formula

@[expose] public section

namespace Phybook.mechanical_energy_conservation

/-- Conservation of mechanical energy: `K_i + U_i = K_f + U_f`. `K_i`: starting kinetic energy (J);
`U_i`: starting potential energy (J); `K_f`: final kinetic energy (J); `U_f`: final potential
energy (J). -/
def formula (K_i U_i K_f U_f : ℝ) : Prop :=
  K_i + U_i = K_f + U_f

/-- Everything the result needs. -/
def assumptions (K_i U_i K_f U_f W_net : ℝ) : Prop :=
  Phybook.work_energy_theorem.formula W_net K_f K_i ∧
    Phybook.conservative_work.formula W_net U_f U_i

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (K_i U_i K_f U_f W_net : ℝ),
    assumptions K_i U_i K_f U_f W_net → formula K_i U_i K_f U_f

end Phybook.mechanical_energy_conservation
