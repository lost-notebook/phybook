module

public import Mathlib
public import physics.condensed_matter.semiconductors.mass_action.Formula

@[expose] public section

namespace Phybook.doped_carriers

/-- Carriers in an n-type semiconductor: `n = N_D; p = n_i**2 / N_D`. `n`: electrons in each cubic
metre (1/m^3); `N_D`: added donor atoms in each cubic metre (1/m^3); `p`: holes in each cubic
metre (1/m^3); `n_i`: undoped carrier concentration at this temperature (1/m^3). -/
def formula (n N_D p n_i : ℝ) : Prop :=
  n = N_D ∧ p = n_i ^ 2 / N_D

/-- Everything the result needs. -/
def assumptions (n N_D p n_i N_c N_v E_g k_B T : ℝ) : Prop :=
  0 < N_D ∧ n = N_D ∧ Phybook.mass_action.formula n p N_c N_v E_g k_B T ∧
    Phybook.mass_action.formula n_i n_i N_c N_v E_g k_B T

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (n N_D p n_i N_c N_v E_g k_B T : ℝ),
    assumptions n N_D p n_i N_c N_v E_g k_B T → formula n N_D p n_i

end Phybook.doped_carriers
