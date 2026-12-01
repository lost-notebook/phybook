module

public import Mathlib
public import physics.classical_mechanics.dynamics.newton_third_law.Formula
public import physics.classical_mechanics.momentum.impulse.Formula
public import physics.classical_mechanics.momentum.impulse_momentum_theorem.Formula

@[expose] public section

namespace Phybook.momentum_conservation

/-- Conservation of momentum for two objects: `p_1i + p_2i = p_1f + p_2f`. `p_1i`: starting momentum
of object 1 (kg*m/s); `p_2i`: starting momentum of object 2 (kg*m/s); `p_1f`: final momentum of
object 1 (kg*m/s); `p_2f`: final momentum of object 2 (kg*m/s). -/
def formula (p_1i p_2i p_1f p_2f : ℝ) : Prop :=
  p_1i + p_2i = p_1f + p_2f

/-- Everything the result needs. -/
def assumptions (p_1i p_2i p_1f p_2f F_12 F_21 J_1 J_2 Δt : ℝ) : Prop :=
  0 < Δt ∧ Phybook.newton_third_law.formula F_12 F_21 ∧
    Phybook.impulse.formula J_2 F_12 Δt ∧ Phybook.impulse.formula J_1 F_21 Δt ∧
    Phybook.impulse_momentum_theorem.formula J_1 p_1f p_1i ∧
    Phybook.impulse_momentum_theorem.formula J_2 p_2f p_2i

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (p_1i p_2i p_1f p_2f F_12 F_21 J_1 J_2 Δt : ℝ),
    assumptions p_1i p_2i p_1f p_2f F_12 F_21 J_1 J_2 Δt → formula p_1i p_2i p_1f p_2f

end Phybook.momentum_conservation
