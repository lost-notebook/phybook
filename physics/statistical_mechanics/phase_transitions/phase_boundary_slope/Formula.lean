module

public import Mathlib

@[expose] public section

namespace Phybook.phase_boundary_slope

/-- Pressure and temperature at a phase change: `dp_dT = L_m / (T * dV_m)`. `dp_dT`: slope of the
boundary on a pressure–temperature graph (Pa/K); `L_m`: heat absorbed by one mole when it
changes state (J/mol); `T`: absolute temperature (K); `dV_m`: increase in volume for one mole
(m^3/mol). -/
def formula (dp_dT L_m T ΔV : ℝ) : Prop :=
  dp_dT = L_m / (T * ΔV)

/-- Everything the result needs. -/
def assumptions (dp_dT L_m T ΔV S₁ S₂ V₁ V₂ : ℝ) : Prop :=
  0 < T ∧ ΔV ≠ 0 ∧ ΔV = V₂ - V₁ ∧ L_m = T * (S₂ - S₁) ∧
    -S₁ + V₁ * dp_dT = -S₂ + V₂ * dp_dT

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (dp_dT L_m T ΔV S₁ S₂ V₁ V₂ : ℝ),
    assumptions dp_dT L_m T ΔV S₁ S₂ V₁ V₂ → formula dp_dT L_m T ΔV

end Phybook.phase_boundary_slope
