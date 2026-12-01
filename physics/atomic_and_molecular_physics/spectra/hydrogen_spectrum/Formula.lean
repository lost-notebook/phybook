module

public import Mathlib
public import physics.quantum_mechanics.quantum_states.photon_energy.Formula
public import physics.waves_and_acoustics.wave_motion.wave_speed.Formula

@[expose] public section

namespace Phybook.hydrogen_spectrum

/-- Hydrogen spectral lines: `1 / lam = Ry * (1 / n_1**2 - 1 / n_2**2)`. `lam`: wavelength in empty
space (m); `Ry`: Rydberg constant for hydrogen (1/m); `n_1`: lower level; `n_2`: higher level. -/
def formula (lam Ry n_1 n_2 : ℝ) : Prop :=
  1 / lam = Ry * (1 / n_1 ^ 2 - 1 / n_2 ^ 2)

/-- Everything the result needs. -/
def assumptions (lam Ry n_1 n_2 h c_0 E_1 E_2 E_p f : ℝ) : Prop :=
  0 < lam ∧ 0 < h ∧ 0 < c_0 ∧ 0 < n_1 ∧ n_1 < n_2 ∧
    E_1 = -(h * c_0 * Ry / n_1 ^ 2) ∧ E_2 = -(h * c_0 * Ry / n_2 ^ 2) ∧ E_p = E_2 - E_1 ∧
    Phybook.photon_energy.formula E_p h f ∧ Phybook.wave_speed.formula c_0 f lam

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (lam Ry n_1 n_2 h c_0 E_1 E_2 E_p f : ℝ),
    assumptions lam Ry n_1 n_2 h c_0 E_1 E_2 E_p f → formula lam Ry n_1 n_2

end Phybook.hydrogen_spectrum
