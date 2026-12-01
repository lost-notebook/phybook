module

public import Mathlib
public import physics.classical_mechanics.momentum.linear_momentum.Formula
public import physics.classical_mechanics.momentum.momentum_conservation.Formula
public import physics.classical_mechanics.energy.kinetic_energy.Formula

@[expose] public section

namespace Phybook.elastic_collision

/-- Elastic collision along a line: `u_1 = ((m_1 - m_2) * v_1 + 2 * m_2 * v_2) / (m_1 + m_2); u_2 =
((m_2 - m_1) * v_2 + 2 * m_1 * v_1) / (m_1 + m_2)`. `u_1`: velocity of object 1 after (m/s);
`u_2`: velocity of object 2 after (m/s); `m_1`: mass of object 1 (kg); `m_2`: mass of object 2
(kg); `v_1`: velocity of object 1 before (m/s); `v_2`: velocity of object 2 before (m/s). -/
def formula (u_1 u_2 m_1 m_2 v_1 v_2 : ℝ) : Prop :=
  u_1 = ((m_1 - m_2) * v_1 + 2 * m_2 * v_2) / (m_1 + m_2) ∧
    u_2 = ((m_2 - m_1) * v_2 + 2 * m_1 * v_1) / (m_1 + m_2)

/-- Everything the result needs. -/
def assumptions (u_1 u_2 m_1 m_2 v_1 v_2 p_1i p_2i p_1f p_2f K_1i K_2i K_1f K_2f : ℝ) : Prop :=
  0 < m_1 ∧ 0 < m_2 ∧ u_1 ≠ v_1 ∧
    Phybook.linear_momentum.formula p_1i m_1 v_1 ∧ Phybook.linear_momentum.formula p_2i m_2 v_2 ∧
    Phybook.linear_momentum.formula p_1f m_1 u_1 ∧ Phybook.linear_momentum.formula p_2f m_2 u_2 ∧
    Phybook.momentum_conservation.formula p_1i p_2i p_1f p_2f ∧
    Phybook.kinetic_energy.formula K_1i m_1 v_1 ∧ Phybook.kinetic_energy.formula K_2i m_2 v_2 ∧
    Phybook.kinetic_energy.formula K_1f m_1 u_1 ∧ Phybook.kinetic_energy.formula K_2f m_2 u_2 ∧
    K_1i + K_2i = K_1f + K_2f

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (u_1 u_2 m_1 m_2 v_1 v_2 p_1i p_2i p_1f p_2f K_1i K_2i K_1f K_2f : ℝ),
    assumptions u_1 u_2 m_1 m_2 v_1 v_2 p_1i p_2i p_1f p_2f K_1i K_2i K_1f K_2f → formula u_1 u_2 m_1 m_2 v_1 v_2

end Phybook.elastic_collision
