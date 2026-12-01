module

public import Mathlib
public import physics.classical_mechanics.momentum.linear_momentum.Formula
public import physics.classical_mechanics.momentum.momentum_conservation.Formula

@[expose] public section

namespace Phybook.inelastic_collision

/-- Collision where objects stick together: `v_f = (m_1 * v_1 + m_2 * v_2) / (m_1 + m_2)`. `v_f`:
shared velocity after the collision (m/s); `m_1`: mass of object 1 (kg); `v_1`: velocity of
object 1 before (m/s); `m_2`: mass of object 2 (kg); `v_2`: velocity of object 2 before (m/s). -/
def formula (v_f m_1 v_1 m_2 v_2 : ℝ) : Prop :=
  v_f = (m_1 * v_1 + m_2 * v_2) / (m_1 + m_2)

/-- Everything the result needs. -/
def assumptions (v_f m_1 v_1 m_2 v_2 p_1i p_2i p_1f p_2f : ℝ) : Prop :=
  0 < m_1 ∧ 0 < m_2 ∧ Phybook.linear_momentum.formula p_1i m_1 v_1 ∧
    Phybook.linear_momentum.formula p_2i m_2 v_2 ∧ Phybook.linear_momentum.formula p_1f m_1 v_f ∧
    Phybook.linear_momentum.formula p_2f m_2 v_f ∧
    Phybook.momentum_conservation.formula p_1i p_2i p_1f p_2f

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v_f m_1 v_1 m_2 v_2 p_1i p_2i p_1f p_2f : ℝ),
    assumptions v_f m_1 v_1 m_2 v_2 p_1i p_2i p_1f p_2f → formula v_f m_1 v_1 m_2 v_2

end Phybook.inelastic_collision
