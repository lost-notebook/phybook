module

public import Mathlib

@[expose] public section

namespace Phybook.clausius_clapeyron

/-- Vapour pressure and temperature (Clausius–Clapeyron): `e_2 = e_1 * exp((L_m / R) * (1 / T_1 - 1
/ T_2))`. `e_2`: saturation vapour pressure at T_2 (Pa); `e_1`: saturation vapour pressure at
T_1 (Pa); `L_m`: latent heat for one mole (J/mol); `R`: gas constant (J/(mol*K)); `T_1`: first
absolute temperature (K); `T_2`: second absolute temperature (K). -/
def formula (e_2 e_1 L_m R T_1 T_2 : ℝ) : Prop :=
  e_2 = e_1 * Real.exp (L_m / R * (1 / T_1 - 1 / T_2))

/-- Everything the result needs. -/
def assumptions (e_2 e_1 L_m R T_1 T_2 k : ℝ) (z y : ℝ → ℝ) : Prop :=
  0 < R ∧ 0 < T_1 ∧ 0 < T_2 ∧ k = L_m / R ∧ (∀ u, HasDerivAt z (-(k * z u)) u) ∧
    y = (fun s => z (1 / T_1 + s)) ∧ e_1 = z (1 / T_1) ∧ e_2 = z (1 / T_2)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (e_2 e_1 L_m R T_1 T_2 k : ℝ) (z y : ℝ → ℝ),
    assumptions e_2 e_1 L_m R T_1 T_2 k z y → formula e_2 e_1 L_m R T_1 T_2

end Phybook.clausius_clapeyron
