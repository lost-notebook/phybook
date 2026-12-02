module

public import Mathlib
public import physics.statistical_mechanics.kinetic_theory.einstein_relation.Formula
public import physics.fluid_dynamics.drag.stokes_law.Formula

@[expose] public section

namespace Phybook.stokes_einstein_diffusion

/-- Stokes–Einstein diffusion: `D = k_B * T / (6 * pi * eta * r)`. `D`: diffusion coefficient
(m^2/s); `k_B`: Boltzmann constant (J/K); `T`: absolute temperature (K); `eta`: viscosity
(Pa*s); `r`: sphere radius (m). In the assumptions, a steady force `F_s` (N) moves the sphere at
drift speed `v` (m/s), so its mobility `μ_m` is `v / F_s`. The drift is steady, so the pushing force
equals the Stokes drag `F_s`. -/
def formula (D k_B T η r : ℝ) : Prop :=
  D = k_B * T / (6 * Real.pi * η * r)

/-- Everything the result needs. -/
def assumptions (D k_B T η r μ_m F_s v : ℝ) : Prop :=
  0 < η ∧ 0 < r ∧ 0 < v ∧ Phybook.einstein_relation.formula D μ_m k_B T ∧
    Phybook.stokes_law.formula F_s r η v ∧ μ_m = v / F_s

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (D k_B T η r μ_m F_s v : ℝ),
    assumptions D k_B T η r μ_m F_s v → formula D k_B T η r

end Phybook.stokes_einstein_diffusion
