module

public import Mathlib
public import physics.classical_mechanics.forces.weight.Formula
public import physics.classical_mechanics.momentum.center_of_mass.Formula

@[expose] public section

namespace Phybook.center_of_gravity

/-- Centre of gravity: `x_cg = x_cm`. `x_cg`: position of the centre of gravity (m); `x_cm`:
position of the centre of mass (m). -/
def formula (x_cg x_cm : ℝ) : Prop :=
  x_cg = x_cm

/-- Everything the result needs. -/
def assumptions (x_cg x_cm m_1 x_1 m_2 x_2 g W_1 W_2 : ℝ) : Prop :=
  0 < m_1 ∧ 0 < m_2 ∧ 0 < g ∧ Phybook.weight.formula W_1 m_1 g ∧
    Phybook.weight.formula W_2 m_2 g ∧
    (W_1 + W_2) * x_cg = W_1 * x_1 + W_2 * x_2 ∧
    Phybook.center_of_mass.formula x_cm m_1 x_1 m_2 x_2

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (x_cg x_cm m_1 x_1 m_2 x_2 g W_1 W_2 : ℝ),
    assumptions x_cg x_cm m_1 x_1 m_2 x_2 g W_1 W_2 → formula x_cg x_cm

end Phybook.center_of_gravity
