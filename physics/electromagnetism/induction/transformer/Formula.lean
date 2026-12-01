module

public import Mathlib
public import physics.electromagnetism.induction.faraday_coil.Formula

@[expose] public section

namespace Phybook.transformer

/-- Ideal transformer: `V_s / V_p = N_s / N_p`. `V_s`: voltage across the secondary coil (V); `V_p`:
voltage across the primary coil (V); `N_s`: number of turns in the secondary coil; `N_p`: number
of turns in the primary coil. -/
def formula (V_s V_p N_s N_p : ℝ) : Prop :=
  V_s / V_p = N_s / N_p

/-- Everything the result needs. -/
def assumptions (V_s V_p N_s N_p dΦ : ℝ) : Prop :=
  0 < N_s ∧ 0 < N_p ∧ dΦ ≠ 0 ∧ Phybook.faraday_coil.formula V_s N_s dΦ ∧
    Phybook.faraday_coil.formula V_p N_p dΦ

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (V_s V_p N_s N_p dΦ : ℝ),
    assumptions V_s V_p N_s N_p dΦ → formula V_s V_p N_s N_p

end Phybook.transformer
