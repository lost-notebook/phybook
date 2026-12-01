module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.gases.ideal_gas_law.Formula

@[expose] public section

namespace Phybook.compressed_gas_energy

/-- Extra internal energy in compressed gas: `E_x = (p_1 - p_0) * V / (gamma - 1)`. `E_x`: extra
internal energy compared with gas at pressure p_0 (J); `p_1`: starting absolute pressure (Pa);
`p_0`: surrounding absolute pressure (Pa); `V`: container volume (m^3); `gamma`: ratio of
specific heats. -/
def formula (E_x p_1 p_0 V γ : ℝ) : Prop :=
  E_x = (p_1 - p_0) * V / (γ - 1)

/-- Everything the result needs. -/
def assumptions (E_x p_1 p_0 V γ n₁ n₀ R T₁ T₀ C_v : ℝ) : Prop :=
  1 < γ ∧ C_v = R / (γ - 1) ∧ Phybook.ideal_gas_law.formula p_1 V n₁ R T₁ ∧
    Phybook.ideal_gas_law.formula p_0 V n₀ R T₀ ∧ E_x = n₁ * C_v * T₁ - n₀ * C_v * T₀

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (E_x p_1 p_0 V γ n₁ n₀ R T₁ T₀ C_v : ℝ),
    assumptions E_x p_1 p_0 V γ n₁ n₀ R T₁ T₀ C_v → formula E_x p_1 p_0 V γ

end Phybook.compressed_gas_energy
