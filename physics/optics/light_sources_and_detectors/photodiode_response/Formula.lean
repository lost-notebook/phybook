module

public import Mathlib
public import physics.quantum_mechanics.quantum_states.photon_energy.Formula
public import physics.waves_and_acoustics.wave_motion.wave_speed.Formula

@[expose] public section

namespace Phybook.photodiode_response

/-- Photodiode response: `R_p = eta_q * e * lam / (h * c_0)`. `R_p`: current for each watt of light
(A/W); `eta_q`: quantum efficiency, from 0 to 1; `e`: size of an electron's charge (C); `lam`:
wavelength in empty space (m); `h`: Planck constant (J*s); `c_0`: speed of light in empty space
(m/s). -/
def formula (R_p η_q e lam h c_0 : ℝ) : Prop :=
  R_p = η_q * e * lam / (h * c_0)

/-- Everything the result needs. -/
def assumptions (R_p η_q e lam h c_0 P E f i : ℝ) : Prop :=
  0 < h ∧ 0 < c_0 ∧ 0 < lam ∧ 0 < f ∧ 0 < P ∧ Phybook.photon_energy.formula E h f ∧
    Phybook.wave_speed.formula c_0 f lam ∧ i = η_q * e * (P / E) ∧ R_p = i / P

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (R_p η_q e lam h c_0 P E f i : ℝ),
    assumptions R_p η_q e lam h c_0 P E f i → formula R_p η_q e lam h c_0

end Phybook.photodiode_response
