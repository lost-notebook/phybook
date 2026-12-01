module

public import Mathlib

@[expose] public section

namespace Phybook.compton_shift

/-- Compton scattering: `lam_2 - lam_1 = h * (1 - cos(theta)) / (m_e * c_0)`. `lam_2`: photon
wavelength after scattering (m); `lam_1`: photon wavelength before scattering (m); `h`: Planck
constant (J*s); `theta`: angle between the photon's old and new directions (rad); `m_e`:
electron mass (kg); `c_0`: speed of light in empty space (m/s). -/
def formula (lam_2 lam_1 h θ m_e c_0 : ℝ) : Prop :=
  lam_2 - lam_1 = h * (1 - Real.cos θ) / (m_e * c_0)

/-- Everything the result needs. -/
def assumptions (lam_2 lam_1 h θ m_e c_0 p₁ p₂ p_e : ℝ) : Prop :=
  0 < lam_1 ∧ 0 < lam_2 ∧ 0 < h ∧ 0 < m_e ∧ 0 < c_0 ∧ p₁ = h / lam_1 ∧ p₂ = h / lam_2 ∧
    p_e ^ 2 = p₁ ^ 2 + p₂ ^ 2 - 2 * p₁ * p₂ * Real.cos θ ∧
    (p₁ * c_0 - p₂ * c_0 + m_e * c_0 ^ 2) ^ 2 = (p_e * c_0) ^ 2 + (m_e * c_0 ^ 2) ^ 2

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (lam_2 lam_1 h θ m_e c_0 p₁ p₂ p_e : ℝ),
    assumptions lam_2 lam_1 h θ m_e c_0 p₁ p₂ p_e → formula lam_2 lam_1 h θ m_e c_0

end Phybook.compton_shift
