module

public import Mathlib
public import physics.quantum_mechanics.quantum_states.photon_energy.Formula
public import physics.waves_and_acoustics.wave_motion.wave_speed.Formula

@[expose] public section

namespace Phybook.led_wavelength

/-- Approximate LED wavelength: `lam = h * c_0 / E_g`. `lam`: approximate wavelength in empty space
(m); `h`: Planck constant (J*s); `c_0`: speed of light in empty space (m/s); `E_g`: band gap
(J). -/
def formula (lam h c_0 E_g : ℝ) : Prop :=
  lam = h * c_0 / E_g

/-- Everything the result needs. -/
def assumptions (lam h c_0 E_g f : ℝ) : Prop :=
  0 < h ∧ 0 < f ∧ Phybook.photon_energy.formula E_g h f ∧
    Phybook.wave_speed.formula c_0 f lam

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (lam h c_0 E_g f : ℝ),
    assumptions lam h c_0 E_g f → formula lam h c_0 E_g

end Phybook.led_wavelength
