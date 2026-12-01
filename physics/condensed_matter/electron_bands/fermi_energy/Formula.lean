module

public import Mathlib

@[expose] public section

namespace Phybook.fermi_energy

/-- Fermi energy of free electrons: `E_F = hbar**2 * (3 * pi**2 * n)**(2/3) / (2 * m_e)`. `E_F`:
Fermi energy, measured from the lowest state (J); `hbar`: reduced Planck constant (J*s); `n`:
free electrons in each cubic metre (1/m^3); `m_e`: electron mass (kg). -/
def formula (E_F ħ n m_e : ℝ) : Prop :=
  E_F = ħ ^ 2 * (3 * Real.pi ^ 2 * n) ^ (2 / 3 : ℝ) / (2 * m_e)

/-- Everything the result needs. -/
def assumptions (E_F ħ n m_e k : ℝ) : Prop :=
  0 < m_e ∧ 0 < k ∧ n = k ^ 3 / (3 * Real.pi ^ 2) ∧ E_F = ħ ^ 2 * k ^ 2 / (2 * m_e)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (E_F ħ n m_e k : ℝ),
    assumptions E_F ħ n m_e k → formula E_F ħ n m_e

end Phybook.fermi_energy
