module

public import Mathlib
public import physics.relativity.relativistic_energy_and_momentum.relativistic_energy.Formula

@[expose] public section

namespace Phybook.nuclear_binding_energy

/-- Nuclear binding energy: `E_b = (Z * m_p + N_n * m_n - m_nuc) * c_0**2`. `E_b`: nuclear binding
energy (J); `Z`: number of protons; `m_p`: proton mass (kg); `N_n`: number of neutrons; `m_n`:
neutron mass (kg); `m_nuc`: nucleus mass, without electrons (kg); `c_0`: speed of light in empty
space (m/s). -/
def formula (E_b Z m_p N_n m_n m_nuc c_0 : ℝ) : Prop :=
  E_b = (Z * m_p + N_n * m_n - m_nuc) * c_0 ^ 2

/-- Everything the result needs. -/
def assumptions (E_b Z m_p N_n m_n m_nuc c_0 E_p E_n E_nuc : ℝ) : Prop :=
  Phybook.relativistic_energy.formula E_p 1 m_p c_0 ∧
    Phybook.relativistic_energy.formula E_n 1 m_n c_0 ∧
    Phybook.relativistic_energy.formula E_nuc 1 m_nuc c_0 ∧ E_b = Z * E_p + N_n * E_n - E_nuc

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (E_b Z m_p N_n m_n m_nuc c_0 E_p E_n E_nuc : ℝ),
    assumptions E_b Z m_p N_n m_n m_nuc c_0 E_p E_n E_nuc → formula E_b Z m_p N_n m_n m_nuc c_0

end Phybook.nuclear_binding_energy
