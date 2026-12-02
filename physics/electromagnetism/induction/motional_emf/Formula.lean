module

public import Mathlib
public import physics.electromagnetism.induction.faraday_coil.Formula

@[expose] public section

namespace Phybook.motional_emf

/-- Motional EMF: `emf = B * l * v`. `emf`: size of the voltage (V); `B`: size of the magnetic field
(T); `l`: rod length (m); `v`: rod speed (m/s). In the assumptions, `emf_s` is the voltage with
its sign and `dΦ` is the rate of change of flux (V), which is `B * l * v` because the loop's
area grows by `l * v` each second. -/
def formula (emf B l v : ℝ) : Prop :=
  emf = B * l * v

/-- Everything the result needs. -/
def assumptions (emf B l v emf_s dΦ : ℝ) : Prop :=
  0 ≤ B ∧ 0 ≤ l ∧ 0 ≤ v ∧ Phybook.faraday_coil.formula emf_s 1 dΦ ∧ dΦ = B * l * v ∧ emf = |emf_s|

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (emf B l v emf_s dΦ : ℝ),
    assumptions emf B l v emf_s dΦ → formula emf B l v

end Phybook.motional_emf
