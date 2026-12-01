module

public import Mathlib

@[expose] public section

namespace Phybook.saha_equation

/-- Saha equation: `n_e * n_i / n_n = 2 * (Z_i / Z_n) * (2 * pi * m_e * k_B * T / h**2)**(3/2) *
exp(-E_i / (k_B * T))`. `n_e`: electrons in each cubic metre (1/m^3); `n_i`: singly charged ions
in each cubic metre (1/m^3); `n_n`: neutral atoms in each cubic metre (1/m^3); `Z_i`: ion's
internal partition function; `Z_n`: neutral atom's internal partition function; `m_e`: electron
mass (kg); `k_B`: Boltzmann constant (J/K); `T`: absolute temperature (K); `h`: Planck constant
(J*s); `E_i`: energy needed to remove one electron (J). -/
def formula (n_e n_i n_n Z_i Z_n m_e k_B T h E_i : ℝ) : Prop :=
  n_e * n_i / n_n = 2 * (Z_i / Z_n) *
    (2 * Real.pi * m_e * k_B * T / h ^ 2) ^ (3 / 2 : ℝ) * Real.exp (-E_i / (k_B * T))

end Phybook.saha_equation
