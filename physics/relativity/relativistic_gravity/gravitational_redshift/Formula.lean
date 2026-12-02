module

public import Mathlib
public import physics.relativity.relativistic_gravity.gravitational_time_dilation.Formula
public import physics.relativity.black_holes.schwarzschild_radius.Formula

@[expose] public section

namespace Phybook.gravitational_redshift

/-- Gravitational redshift: `E_inf = E_R * sqrt(1 - 2 * G * M / (R * c_0**2))`. `E_inf`: energy far
away (J); `E_R`: energy where sent (J); `G`: gravitational constant; `M`: mass (kg); `R`:
distance from the centre where sent (m); `c_0`: speed of light (m/s). In the assumptions, a
clock at `R` ticks `Δτ` while a far clock ticks `Δt`; the light's energy is proportional to how
often its waves arrive, so `E_inf * Δt = E_R * Δτ`. -/
def formula (E_inf E_R G M R c_0 : ℝ) : Prop :=
  E_inf = E_R * Real.sqrt (1 - 2 * G * M / (R * c_0 ^ 2))

/-- Everything the result needs. -/
def assumptions (E_inf E_R G M R c_0 Δτ Δt R_s : ℝ) : Prop :=
  0 < Δt ∧ Phybook.gravitational_time_dilation.formula Δτ Δt R_s R ∧
    Phybook.schwarzschild_radius.formula R_s G M c_0 ∧ E_inf * Δt = E_R * Δτ

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (E_inf E_R G M R c_0 Δτ Δt R_s : ℝ),
    assumptions E_inf E_R G M R c_0 Δτ Δt R_s → formula E_inf E_R G M R c_0

end Phybook.gravitational_redshift
