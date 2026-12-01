module

public import Mathlib
public import physics.classical_mechanics.forces.weight.Formula
public import physics.classical_mechanics.forces.weight_on_slope.Formula
public import physics.classical_mechanics.forces.slope_normal_force.Formula
public import physics.classical_mechanics.friction.kinetic_friction.Formula
public import physics.classical_mechanics.dynamics.newton_second_law.Formula

@[expose] public section

namespace Phybook.box_on_ramp_sliding_acceleration

/-- Box on a ramp: acceleration while sliding down: `a = g * (sin(theta) - mu_k * cos(theta))`. `a`:
acceleration down the ramp (m/s^2); `g`: strength of gravity (m/s^2); `theta`: ramp angle from
horizontal (rad); `mu_k`: coefficient of kinetic friction. -/
def formula (a g θ μ_k : ℝ) : Prop :=
  a = g * (Real.sin θ - μ_k * Real.cos θ)

/-- Everything the result needs. -/
def assumptions (a g θ μ_k m W W_par W_perp N f : ℝ) : Prop :=
  0 < m ∧ 0 < g ∧ Phybook.weight.formula W m g ∧
    Phybook.weight_on_slope.formula W_par W_perp W θ ∧
    Phybook.slope_normal_force.formula N W θ ∧ Phybook.kinetic_friction.formula f μ_k N ∧
    Phybook.newton_second_law.formula (W_par - f) m a

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (a g θ μ_k m W W_par W_perp N f : ℝ),
    assumptions a g θ μ_k m W W_par W_perp N f → formula a g θ μ_k

end Phybook.box_on_ramp_sliding_acceleration
