module

public import Mathlib
public import physics.fluid_dynamics.pressure.mass_density.Formula
public import physics.classical_mechanics.energy.work_energy_theorem.Formula
public import physics.classical_mechanics.energy.conservative_work.Formula
public import physics.classical_mechanics.energy.kinetic_energy.Formula
public import physics.classical_mechanics.energy.gravitational_potential_energy.Formula

@[expose] public section

namespace Phybook.bernoulli_equation

/-- Bernoulli's equation: `p_1 + rho * v_1**2 / 2 + rho * g * y_1 = p_2 + rho * v_2**2 / 2 + rho * g
* y_2`. `p_1`: pressure at point 1 (Pa); `rho`: fluid density (kg/m^3); `v_1`: speed at point 1
(m/s); `g`: strength of gravity (m/s^2); `y_1`: height of point 1 (m); `p_2`: pressure at point
2 (Pa); `v_2`: speed at point 2 (m/s); `y_2`: height of point 2 (m). -/
def formula (p_1 ρ v_1 g y_1 p_2 v_2 y_2 : ℝ) : Prop :=
  p_1 + ρ * v_1 ^ 2 / 2 + ρ * g * y_1 = p_2 + ρ * v_2 ^ 2 / 2 + ρ * g * y_2

/-- Everything the result needs. -/
def assumptions (p_1 ρ v_1 g y_1 p_2 v_2 y_2 m V W_net W_g K_1 K_2 U_1 U_2 : ℝ) : Prop :=
  0 < V ∧ 0 < m ∧ Phybook.mass_density.formula ρ m V ∧
    W_net = (p_1 - p_2) * V + W_g ∧ Phybook.work_energy_theorem.formula W_net K_2 K_1 ∧
    Phybook.conservative_work.formula W_g U_2 U_1 ∧
    Phybook.kinetic_energy.formula K_1 m v_1 ∧ Phybook.kinetic_energy.formula K_2 m v_2 ∧
    Phybook.gravitational_potential_energy.formula U_1 m g y_1 ∧
    Phybook.gravitational_potential_energy.formula U_2 m g y_2

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (p_1 ρ v_1 g y_1 p_2 v_2 y_2 m V W_net W_g K_1 K_2 U_1 U_2 : ℝ),
    assumptions p_1 ρ v_1 g y_1 p_2 v_2 y_2 m V W_net W_g K_1 K_2 U_1 U_2 → formula p_1 ρ v_1 g y_1 p_2 v_2 y_2

end Phybook.bernoulli_equation
