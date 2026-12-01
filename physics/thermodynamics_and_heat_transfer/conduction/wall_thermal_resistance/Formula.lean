module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.conduction.fourier_conduction.Formula
public import physics.thermodynamics_and_heat_transfer.conduction.thermal_resistance.Formula

@[expose] public section

namespace Phybook.wall_thermal_resistance

/-- Thermal resistance of a flat wall: `R_t = L / (k * A)`. `R_t`: thermal resistance (K/W); `L`:
thickness of the wall (m); `k`: thermal conductivity (W/(m*K)); `A`: area of the wall (m^2). -/
def formula (R_t L k A : ℝ) : Prop :=
  R_t = L / (k * A)

/-- Everything the result needs. -/
def assumptions (R_t L k A q T_1 T_2 : ℝ) : Prop :=
  0 < L ∧ 0 < k ∧ 0 < A ∧ T_2 < T_1 ∧ Phybook.fourier_conduction.formula q k A T_1 T_2 L ∧
    Phybook.thermal_resistance.formula R_t (T_1 - T_2) q

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (R_t L k A q T_1 T_2 : ℝ),
    assumptions R_t L k A q T_1 T_2 → formula R_t L k A

end Phybook.wall_thermal_resistance
