module

public import Mathlib
public import physics.classical_mechanics.dynamics.newton_second_law.Formula
public import physics.classical_mechanics.motion.average_acceleration.Formula
public import physics.classical_mechanics.momentum.impulse.Formula
public import physics.classical_mechanics.momentum.linear_momentum.Formula

@[expose] public section

namespace Phybook.impulse_momentum_theorem

/-- Impulse–momentum theorem: `J = p_f - p_i`. `J`: impulse from the net force (N*s); `p_f`: final
momentum (kg*m/s); `p_i`: starting momentum (kg*m/s). -/
def formula (J p_f p_i : ℝ) : Prop :=
  J = p_f - p_i

/-- Everything the result needs. -/
def assumptions (J p_f p_i F m a v_f v_i Δv Δt : ℝ) : Prop :=
  0 < m ∧ 0 < Δt ∧ Δv = v_f - v_i ∧ Phybook.newton_second_law.formula F m a ∧
    Phybook.average_acceleration.formula a Δv Δt ∧ Phybook.impulse.formula J F Δt ∧
    Phybook.linear_momentum.formula p_f m v_f ∧ Phybook.linear_momentum.formula p_i m v_i

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (J p_f p_i F m a v_f v_i Δv Δt : ℝ),
    assumptions J p_f p_i F m a v_f v_i Δv Δt → formula J p_f p_i

end Phybook.impulse_momentum_theorem
