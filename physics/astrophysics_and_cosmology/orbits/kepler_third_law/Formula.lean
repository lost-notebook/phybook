module

public import Mathlib
public import physics.astrophysics_and_cosmology.orbits.circular_orbit_speed.Formula
public import physics.classical_mechanics.rotational_motion.tangential_speed.Formula
public import physics.classical_mechanics.oscillations.oscillation_period.Formula

@[expose] public section

namespace Phybook.kepler_third_law

/-- Kepler's third law for a circular orbit: `T**2 = 4 * pi**2 * r**3 / (G * M)`. `T`: orbital
period (s); `r`: distance between centres (m); `G`: gravitational constant (N*m^2/kg^2); `M`:
mass being orbited (kg). -/
def formula (T r G M : ℝ) : Prop :=
  T ^ 2 = 4 * Real.pi ^ 2 * r ^ 3 / (G * M)

/-- Everything the result needs. -/
def assumptions (T r G M v_o ω : ℝ) : Prop :=
  0 < r ∧ 0 < G ∧ 0 < M ∧ 0 < ω ∧ Phybook.circular_orbit_speed.formula v_o G M r ∧
    Phybook.tangential_speed.formula v_o r ω ∧ Phybook.oscillation_period.formula T ω

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (T r G M v_o ω : ℝ),
    assumptions T r G M v_o ω → formula T r G M

end Phybook.kepler_third_law
