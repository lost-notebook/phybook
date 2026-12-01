module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.thermal_radiation.stefan_boltzmann_law.Formula

@[expose] public section

namespace Phybook.planet_temperature

/-- Simple planet temperature: `T_e = (S_0 * (1 - a) / (4 * sigma))**(1/4)`. `T_e`: effective
radiating temperature (K); `S_0`: sunlight intensity at the planet's distance (W/m^2); `a`:
fraction of sunlight reflected (albedo); `sigma`: Stefan–Boltzmann constant (W/(m^2*K^4)). -/
def formula (T_e S_0 a σ : ℝ) : Prop :=
  T_e = (S_0 * (1 - a) / (4 * σ)) ^ (1 / 4 : ℝ)

/-- Everything the result needs. -/
def assumptions (T_e S_0 a σ R P : ℝ) : Prop :=
  0 < R ∧ 0 < σ ∧ 0 < T_e ∧ P = S_0 * (1 - a) * (Real.pi * R ^ 2) ∧
    Phybook.stefan_boltzmann_law.formula P 1 σ (4 * Real.pi * R ^ 2) T_e

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (T_e S_0 a σ R P : ℝ),
    assumptions T_e S_0 a σ R P → formula T_e S_0 a σ

end Phybook.planet_temperature
