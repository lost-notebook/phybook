module

public import Mathlib

@[expose] public section

namespace Phybook.drude_conductivity

/-- Drude conductivity: `sigma = n * e**2 * tau / m_e`. `sigma`: electrical conductivity (S/m); `n`:
moving electrons in each cubic metre (1/m^3); `e`: size of an electron's charge (C); `tau`:
average time used in the model between collisions (s); `m_e`: effective mass of the electrons
(kg). -/
def formula (σ n e τ m_e : ℝ) : Prop :=
  σ = n * e ^ 2 * τ / m_e

/-- Everything the result needs. -/
def assumptions (σ n e τ m_e v E J : ℝ) : Prop :=
  0 < E ∧ 0 < m_e ∧ v = e * E * τ / m_e ∧ J = n * e * v ∧ J = σ * E

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (σ n e τ m_e v E J : ℝ),
    assumptions σ n e τ m_e v E J → formula σ n e τ m_e

end Phybook.drude_conductivity
