module

public import Mathlib
public import physics.relativity.relativistic_energy_and_momentum.relativistic_energy.Formula

@[expose] public section

namespace Phybook.nuclear_reaction_energy

/-- Energy released in a nuclear reaction: `Q = (m_i - m_f) * c_0**2`. `Q`: released energy,
negative if energy must be added (J); `m_i`: total starting rest mass (kg); `m_f`: total final
rest mass (kg); `c_0`: speed of light in empty space (m/s). -/
def formula (Q m_i m_f c_0 : ℝ) : Prop :=
  Q = (m_i - m_f) * c_0 ^ 2

/-- Everything the result needs. -/
def assumptions (Q m_i m_f c_0 K_i K_f E_i E_f : ℝ) : Prop :=
  Phybook.relativistic_energy.formula E_i 1 m_i c_0 ∧
    Phybook.relativistic_energy.formula E_f 1 m_f c_0 ∧ E_i + K_i = E_f + K_f ∧ Q = K_f - K_i

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (Q m_i m_f c_0 K_i K_f E_i E_f : ℝ),
    assumptions Q m_i m_f c_0 K_i K_f E_i E_f → formula Q m_i m_f c_0

end Phybook.nuclear_reaction_energy
