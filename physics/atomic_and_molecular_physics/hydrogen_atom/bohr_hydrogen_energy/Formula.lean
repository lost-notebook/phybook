module

public import Mathlib
public import physics.electromagnetism.electrostatics.coulombs_law.Formula
public import physics.classical_mechanics.dynamics.centripetal_force.Formula
public import physics.classical_mechanics.energy.kinetic_energy.Formula

@[expose] public section

namespace Phybook.bohr_hydrogen_energy

/-- Hydrogen energy levels (Bohr model): `E_n = -m_e * k**2 * e**4 / (2 * n**2 * hbar**2)`. `E_n`:
energy of level n, compared with a free electron and proton at rest (J); `m_e`: electron mass
(kg); `k`: Coulomb constant (N*m^2/C^2); `e`: size of an electron's charge (C); `n`: level
number: 1, 2, 3, ...; `hbar`: reduced Planck constant (J*s). -/
def formula (E_n m_e k e n ħ : ℝ) : Prop :=
  E_n = -m_e * k ^ 2 * e ^ 4 / (2 * n ^ 2 * ħ ^ 2)

/-- Everything the result needs. -/
def assumptions (E_n m_e k e n ħ v r F K : ℝ) : Prop :=
  0 < m_e ∧ 0 < k ∧ 0 < e ∧ 0 < n ∧ 0 < ħ ∧ 0 < v ∧ 0 < r ∧
    Phybook.coulombs_law.formula (-F) k e (-e) r ∧ Phybook.centripetal_force.formula F m_e v r ∧
    m_e * v * r = n * ħ ∧ Phybook.kinetic_energy.formula K m_e v ∧ E_n = K - k * e ^ 2 / r

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (E_n m_e k e n ħ v r F K : ℝ),
    assumptions E_n m_e k e n ħ v r F K → formula E_n m_e k e n ħ

end Phybook.bohr_hydrogen_energy
