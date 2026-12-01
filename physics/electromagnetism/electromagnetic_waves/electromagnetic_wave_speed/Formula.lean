module

public import Mathlib

@[expose] public section

namespace Phybook.electromagnetic_wave_speed

/-- Speed of electromagnetic waves: `c_0 = 1 / sqrt(eps_0 * mu_0)`. `c_0`: speed of light in empty
space (m/s); `eps_0`: permittivity of empty space (F/m); `mu_0`: permeability of empty space
(T*m/A). -/
def formula (c_0 ε_0 μ_0 : ℝ) : Prop :=
  c_0 = 1 / Real.sqrt (ε_0 * μ_0)

/-- Everything the result needs. -/
def assumptions (c_0 ε_0 μ_0 E B : ℝ) : Prop :=
  0 < ε_0 ∧ 0 < μ_0 ∧ 0 < c_0 ∧ 0 < B ∧ E = c_0 * B ∧ B = μ_0 * ε_0 * c_0 * E

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (c_0 ε_0 μ_0 E B : ℝ),
    assumptions c_0 ε_0 μ_0 E B → formula c_0 ε_0 μ_0

end Phybook.electromagnetic_wave_speed
