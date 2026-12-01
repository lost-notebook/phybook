module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.thermal_radiation.stefan_boltzmann_law.Formula

@[expose] public section

namespace Phybook.net_radiation

/-- Net heat radiation to the surroundings: `P_net = e * sigma * A * (T**4 - T_s**4)`. `P_net`:
overall heat radiated away (W); `e`: emissivity of the object; `sigma`: Stefan–Boltzmann
constant (W/(m^2*K^4)); `A`: surface area of the object (m^2); `T`: absolute temperature of the
object (K); `T_s`: absolute temperature of the surroundings (K). -/
def formula (P_net e σ A T T_s : ℝ) : Prop :=
  P_net = e * σ * A * (T ^ 4 - T_s ^ 4)

/-- Everything the result needs. -/
def assumptions (P_net e σ A T T_s P_out P_in : ℝ) : Prop :=
  0 ≤ e ∧ e ≤ 1 ∧ 0 < σ ∧ 0 < A ∧ 0 < T ∧ 0 < T_s ∧
    Phybook.stefan_boltzmann_law.formula P_out e σ A T ∧
    Phybook.stefan_boltzmann_law.formula P_in e σ A T_s ∧ P_net = P_out - P_in

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (P_net e σ A T T_s P_out P_in : ℝ),
    assumptions P_net e σ A T T_s P_out P_in → formula P_net e σ A T T_s

end Phybook.net_radiation
