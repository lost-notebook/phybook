module

public import Mathlib
public import physics.classical_mechanics.dynamics.centripetal_force.Formula

@[expose] public section

namespace Phybook.string_wave_speed

/-- Wave speed on a string: `v = sqrt(F_T / mu)`. `v`: wave speed (m/s); `F_T`: string tension (N);
`mu`: mass of each metre of string (kg/m). -/
def formula (v F_T μ : ℝ) : Prop :=
  v = Real.sqrt (F_T / μ)

/-- Everything the result needs. -/
def assumptions (v F_T μ R θ m F_c : ℝ) : Prop :=
  0 < μ ∧ 0 < R ∧ 0 < θ ∧ 0 ≤ v ∧ m = μ * (2 * R * θ) ∧ F_c = 2 * F_T * θ ∧
    Phybook.centripetal_force.formula F_c m v R

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v F_T μ R θ m F_c : ℝ),
    assumptions v F_T μ R θ m F_c → formula v F_T μ

end Phybook.string_wave_speed
