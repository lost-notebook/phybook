module

public import Mathlib
public import physics.fluid_dynamics.fluid_flow.mass_flow_rate.Formula
public import physics.classical_mechanics.energy.kinetic_energy.Formula

@[expose] public section

namespace Phybook.wind_power

/-- Power carried by wind: `P_w = rho * A * v**3 / 2`. `P_w`: power carried through the area (W);
`rho`: air density (kg/m^3); `A`: area at right angles to the wind (m^2); `v`: wind speed (m/s). -/
def formula (P_w ρ A v : ℝ) : Prop :=
  P_w = ρ * A * v ^ 3 / 2

/-- Everything the result needs. -/
def assumptions (P_w ρ A v m_dot : ℝ) : Prop :=
  0 < ρ ∧ 0 < A ∧ Phybook.mass_flow_rate.formula m_dot ρ A v ∧ Phybook.kinetic_energy.formula P_w m_dot v

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (P_w ρ A v m_dot : ℝ),
    assumptions P_w ρ A v m_dot → formula P_w ρ A v

end Phybook.wind_power
