module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.gases.compressed_gas_energy.Formula

@[expose] public section

namespace Phybook.bursting_balloon_gas_energy

/-- Balloon: extra internal energy of the air: `E_x = 4 * pi * r**3 * dp / (3 * (gamma - 1))`.
`E_x`: extra internal energy compared with air at outside pressure (J); `r`: balloon radius (m);
`dp`: inside pressure minus outside pressure (Pa); `gamma`: ratio of specific heats. -/
def formula (E_x r Δp γ : ℝ) : Prop :=
  E_x = 4 * Real.pi * r ^ 3 * Δp / (3 * (γ - 1))

/-- Everything the result needs. -/
def assumptions (E_x r Δp γ p_1 p_0 V : ℝ) : Prop :=
  0 < r ∧ 1 < γ ∧ V = 4 / 3 * Real.pi * r ^ 3 ∧ Δp = p_1 - p_0 ∧
    Phybook.compressed_gas_energy.formula E_x p_1 p_0 V γ

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (E_x r Δp γ p_1 p_0 V : ℝ),
    assumptions E_x r Δp γ p_1 p_0 V → formula E_x r Δp γ

end Phybook.bursting_balloon_gas_energy
