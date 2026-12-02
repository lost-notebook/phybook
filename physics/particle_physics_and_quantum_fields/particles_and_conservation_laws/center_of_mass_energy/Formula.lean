module

public import Mathlib
public import physics.particle_physics_and_quantum_fields.particles_and_conservation_laws.invariant_mass.Formula
public import physics.relativity.relativistic_energy_and_momentum.energy_momentum_relation.Formula

@[expose] public section

namespace Phybook.center_of_mass_energy

/-- Centre-of-mass energy of a head-on collision: `W**2 = 2 * (E_1 * E_2 + (p_1 * c_0) * (p_2 *
c_0)) + (m_1 * c_0**2)**2 + (m_2 * c_0**2)**2`. Energies in J, momentum sizes in kg*m/s, masses
in kg, `c_0` in m/s. In the assumptions, `M` is the invariant mass of the pair, `E_t` their
total energy and `p_t` their total momentum along the line of the collision, which is `p_1 -
p_2` because they move in opposite directions. -/
def formula (W E_1 E_2 p_1 p_2 m_1 m_2 c_0 : ℝ) : Prop :=
  W ^ 2 = 2 * (E_1 * E_2 + (p_1 * c_0) * (p_2 * c_0)) + (m_1 * c_0 ^ 2) ^ 2 + (m_2 * c_0 ^ 2) ^ 2

/-- Everything the result needs. -/
def assumptions (W E_1 E_2 p_1 p_2 m_1 m_2 c_0 M E_t p_t : ℝ) : Prop :=
  0 < c_0 ∧ 0 ≤ E_t ^ 2 - (p_t * c_0) ^ 2 ∧ Phybook.invariant_mass.formula M E_t p_t c_0 ∧
    W = M * c_0 ^ 2 ∧ E_t = E_1 + E_2 ∧ p_t = p_1 - p_2 ∧
    Phybook.energy_momentum_relation.formula E_1 p_1 c_0 m_1 ∧
    Phybook.energy_momentum_relation.formula E_2 p_2 c_0 m_2

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (W E_1 E_2 p_1 p_2 m_1 m_2 c_0 M E_t p_t : ℝ),
    assumptions W E_1 E_2 p_1 p_2 m_1 m_2 c_0 M E_t p_t → formula W E_1 E_2 p_1 p_2 m_1 m_2 c_0

end Phybook.center_of_mass_energy
