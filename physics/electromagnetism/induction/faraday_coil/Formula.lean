module

public import Mathlib
public import physics.electromagnetism.maxwells_equations.maxwell_equations.Formula

@[expose] public section

namespace Phybook.faraday_coil

/-- Faraday's law for a coil: `emf = -N * dPhi`. `emf`: voltage generated around the coil (V); `N`:
number of turns; `dPhi`: rate of change of flux through each turn (V). -/
def formula (emf N dΦ : ℝ) : Prop :=
  emf = -N * dΦ

/-- Everything the result needs. -/
def assumptions (emf N dΦ Φ_Es Q ε_0 Φ_Bs circ_E circ_B μ_0 I dΦ_E : ℝ) : Prop :=
  0 < N ∧ emf = N * circ_E ∧
    Phybook.maxwell_equations.formula Φ_Es Q ε_0 Φ_Bs circ_E dΦ circ_B μ_0 I dΦ_E

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (emf N dΦ Φ_Es Q ε_0 Φ_Bs circ_E circ_B μ_0 I dΦ_E : ℝ),
    assumptions emf N dΦ Φ_Es Q ε_0 Φ_Bs circ_E circ_B μ_0 I dΦ_E → formula emf N dΦ

end Phybook.faraday_coil
