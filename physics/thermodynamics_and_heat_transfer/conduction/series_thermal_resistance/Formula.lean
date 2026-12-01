module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.conduction.thermal_resistance.Formula

@[expose] public section

namespace Phybook.series_thermal_resistance

/-- Thermal resistances in series: `R_total = R_1 + R_2`. `R_total`: total thermal resistance (K/W);
`R_1`: thermal resistance of layer 1 (K/W); `R_2`: thermal resistance of layer 2 (K/W). -/
def formula (R_total R_1 R_2 : ℝ) : Prop :=
  R_total = R_1 + R_2

/-- Everything the result needs. -/
def assumptions (R_total R_1 R_2 ΔT_1 ΔT_2 q : ℝ) : Prop :=
  0 < q ∧ Phybook.thermal_resistance.formula R_1 ΔT_1 q ∧
    Phybook.thermal_resistance.formula R_2 ΔT_2 q ∧
    Phybook.thermal_resistance.formula R_total (ΔT_1 + ΔT_2) q

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (R_total R_1 R_2 ΔT_1 ΔT_2 q : ℝ),
    assumptions R_total R_1 R_2 ΔT_1 ΔT_2 q → formula R_total R_1 R_2

end Phybook.series_thermal_resistance
