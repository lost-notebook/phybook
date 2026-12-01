module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.gases.ideal_gas_law.Formula

@[expose] public section

namespace Phybook.adiabatic_process

/-- Ideal gas with no heat transfer: `p_1 * V_1**gamma = p_2 * V_2**gamma`. `p_1`: starting absolute
pressure (Pa); `V_1`: starting volume (m^3); `gamma`: ratio of specific heats; `p_2`: final
absolute pressure (Pa); `V_2`: final volume (m^3). -/
def formula (p_1 V_1 γ p_2 V_2 : ℝ) : Prop :=
  p_1 * V_1 ^ γ = p_2 * V_2 ^ γ

/-- Everything the result needs. -/
def assumptions (p_1 V_1 γ p_2 V_2 n R C_v t_1 t_2 : ℝ) (p V T dV dT : ℝ → ℝ) : Prop :=
  0 < n ∧ 0 < R ∧ 1 < γ ∧ C_v = R / (γ - 1) ∧ (∀ t, 0 < V t) ∧ (∀ t, 0 < T t) ∧
    (∀ t, HasDerivAt V (dV t) t) ∧ (∀ t, HasDerivAt T (dT t) t) ∧
    (∀ t, n * C_v * dT t = -(p t * dV t)) ∧
    (∀ t, Phybook.ideal_gas_law.formula (p t) (V t) n R (T t)) ∧
    p_1 = p t_1 ∧ V_1 = V t_1 ∧ p_2 = p t_2 ∧ V_2 = V t_2

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (p_1 V_1 γ p_2 V_2 n R C_v t_1 t_2 : ℝ) (p V T dV dT : ℝ → ℝ),
    assumptions p_1 V_1 γ p_2 V_2 n R C_v t_1 t_2 p V T dV dT → formula p_1 V_1 γ p_2 V_2

end Phybook.adiabatic_process
