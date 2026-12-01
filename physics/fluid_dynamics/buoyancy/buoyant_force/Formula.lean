module

public import Mathlib
public import physics.fluid_dynamics.pressure.hydrostatic_pressure.Formula
public import physics.fluid_dynamics.pressure.fluid_pressure.Formula

@[expose] public section

namespace Phybook.buoyant_force

/-- Archimedes' principle: `F_b = rho * V * g`. `F_b`: upward buoyant force (N); `rho`: density of
the fluid (kg/m^3); `V`: volume of fluid pushed aside (m^3); `g`: strength of gravity (m/s^2). -/
def formula (F_b ρ V g : ℝ) : Prop :=
  F_b = ρ * V * g

/-- Everything the result needs. -/
def assumptions (F_b ρ V g A h d p_0 p_t p_b F_t F_u : ℝ) : Prop :=
  0 < A ∧ 0 < h ∧ 0 ≤ d ∧ V = A * h ∧
    Phybook.hydrostatic_pressure.formula p_t p_0 ρ g d ∧
    Phybook.hydrostatic_pressure.formula p_b p_0 ρ g (d + h) ∧
    Phybook.fluid_pressure.formula p_t F_t A ∧ Phybook.fluid_pressure.formula p_b F_u A ∧
    F_b = F_u - F_t

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (F_b ρ V g A h d p_0 p_t p_b F_t F_u : ℝ),
    assumptions F_b ρ V g A h d p_0 p_t p_b F_t F_u → formula F_b ρ V g

end Phybook.buoyant_force
