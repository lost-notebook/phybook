module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.thermal_radiation.stefan_boltzmann_law.Formula

@[expose] public section

namespace Phybook.star_luminosity

/-- Simple star luminosity: `Lum = 4 * pi * sigma * R**2 * T**4`. `Lum`: power sent out as light and
other radiation (W); `sigma`: Stefan–Boltzmann constant (W/(m^2*K^4)); `R`: star's radius (m);
`T`: effective surface temperature (K). -/
def formula (Lum σ R T : ℝ) : Prop :=
  Lum = 4 * Real.pi * σ * R ^ 2 * T ^ 4

/-- Everything the result needs. -/
def assumptions (Lum σ R T : ℝ) : Prop :=
  0 < σ ∧ 0 < R ∧ 0 < T ∧
    Phybook.stefan_boltzmann_law.formula Lum 1 σ (4 * Real.pi * R ^ 2) T

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (Lum σ R T : ℝ),
    assumptions Lum σ R T → formula Lum σ R T

end Phybook.star_luminosity
