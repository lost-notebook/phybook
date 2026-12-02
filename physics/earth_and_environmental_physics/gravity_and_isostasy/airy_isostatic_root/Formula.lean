module

public import Mathlib
public import physics.fluid_dynamics.pressure.hydrostatic_pressure.Formula

@[expose] public section

namespace Phybook.airy_isostatic_root

/-- Airy isostatic root: `H = rho_c * h / (rho_m - rho_c)`. `H`: root depth (m); `h`: mountain
height (m); `rho_c`: crust density (kg/m^3); `rho_m`: mantle density (kg/m^3). In the
assumptions, `T` is the normal crust thickness (m) and `g` is gravity (m/s^2). Below the
mountain, a column of crust `h + T + H` deep gives pressure `p_1`. Nearby, crust `T` deep gives
`p_m`, and mantle `H` deep below it gives `p_2`. The two pressures are equal at the same depth. -/
def formula (H h ρ_c ρ_m : ℝ) : Prop :=
  H = ρ_c * h / (ρ_m - ρ_c)

/-- Everything the result needs. -/
def assumptions (H h ρ_c ρ_m g T p_1 p_m p_2 : ℝ) : Prop :=
  0 < g ∧ ρ_c < ρ_m ∧ Phybook.hydrostatic_pressure.formula p_1 0 ρ_c g (h + T + H) ∧
    Phybook.hydrostatic_pressure.formula p_m 0 ρ_c g T ∧
    Phybook.hydrostatic_pressure.formula p_2 p_m ρ_m g H ∧ p_1 = p_2

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (H h ρ_c ρ_m g T p_1 p_m p_2 : ℝ),
    assumptions H h ρ_c ρ_m g T p_1 p_m p_2 → formula H h ρ_c ρ_m

end Phybook.airy_isostatic_root
