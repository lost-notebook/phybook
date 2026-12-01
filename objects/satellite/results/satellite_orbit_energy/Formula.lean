module

public import Mathlib
public import physics.astrophysics_and_cosmology.orbits.circular_orbit_speed.Formula
public import physics.classical_mechanics.energy.kinetic_energy.Formula
public import physics.classical_mechanics.gravity.gravitational_potential_energy_general.Formula

@[expose] public section

namespace Phybook.satellite_orbit_energy

/-- Satellite: total energy in a circular orbit: `E = -G * M * m / (2 * r)`. `E`: total mechanical
energy (J); `G`: gravitational constant (N*m^2/kg^2); `M`: planet mass (kg); `m`: satellite mass
(kg); `r`: distance between centres (m). -/
def formula (E G M m r : ℝ) : Prop :=
  E = -(G * M * m / (2 * r))

/-- Everything the result needs. -/
def assumptions (E G M m r v_o K U : ℝ) : Prop :=
  0 < G ∧ 0 < M ∧ 0 < r ∧ Phybook.circular_orbit_speed.formula v_o G M r ∧
    Phybook.kinetic_energy.formula K m v_o ∧
    Phybook.gravitational_potential_energy_general.formula U G M m r ∧ E = K + U

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (E G M m r v_o K U : ℝ),
    assumptions E G M m r v_o K U → formula E G M m r

end Phybook.satellite_orbit_energy
