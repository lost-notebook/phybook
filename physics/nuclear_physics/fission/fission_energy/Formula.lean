module

public import Mathlib
public import physics.nuclear_physics.nuclear_reactions.nuclear_reaction_energy.Formula

@[expose] public section

namespace Phybook.fission_energy

/-- Fission energy from binding energies: `Q = B_f - B_i`. `Q`: energy released (J); `B_f`: total
binding energy of final nuclei (J); `B_i`: total binding energy of starting nuclei (J). -/
def formula (Q B_f B_i : ℝ) : Prop :=
  Q = B_f - B_i

/-- Everything the result needs. -/
def assumptions (Q B_f B_i m_i m_f c_0 M : ℝ) : Prop :=
  0 < c_0 ∧ Phybook.nuclear_reaction_energy.formula Q m_i m_f c_0 ∧
    B_i = (M - m_i) * c_0 ^ 2 ∧ B_f = (M - m_f) * c_0 ^ 2

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (Q B_f B_i m_i m_f c_0 M : ℝ),
    assumptions Q B_f B_i m_i m_f c_0 M → formula Q B_f B_i

end Phybook.fission_energy
