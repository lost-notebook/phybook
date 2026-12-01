module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.gases.ideal_gas_law.Formula

@[expose] public section

namespace Phybook.isothermal_work

/-- Work by a gas at constant temperature: `W = n * R * T * log(V_2 / V_1)`. `W`: work done by the
gas (J); `n`: amount of gas (mol); `R`: gas constant (J/(mol*K)); `T`: constant absolute
temperature (K); `V_2`: final volume (m^3); `V_1`: starting volume (m^3). -/
def formula (W n R T V_2 V_1 : ℝ) : Prop :=
  W = n * R * T * Real.log (V_2 / V_1)

/-- Everything the result needs. -/
def assumptions (W n R T V_2 V_1 : ℝ) (p : ℝ → ℝ) : Prop :=
  0 < V_1 ∧ 0 < V_2 ∧ (∀ V, 0 < V → Phybook.ideal_gas_law.formula (p V) V n R T) ∧
    W = ∫ V in V_1..V_2, p V

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (W n R T V_2 V_1 : ℝ) (p : ℝ → ℝ),
    assumptions W n R T V_2 V_1 p → formula W n R T V_2 V_1

end Phybook.isothermal_work
