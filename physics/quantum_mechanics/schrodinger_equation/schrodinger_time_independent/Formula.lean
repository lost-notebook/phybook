module

public import Mathlib

@[expose] public section

namespace Phybook.schrodinger_time_independent

/-- A smooth real wave function `ψ` (1/√m), with second derivative `ψ_xx` (1/m^2.5), has energy `E`
(J) in potential `U` (J). `ħ` is the reduced Planck constant (J·s) and `m` is the mass (kg). -/
def formula (ħ m E : ℝ) (U ψ ψ_xx : ℝ → ℝ) : Prop :=
  ∃ ψ_x : ℝ → ℝ, (∀ x, HasDerivAt ψ (ψ_x x) x) ∧ (∀ x, HasDerivAt ψ_x (ψ_xx x) x) ∧
    ∀ x, -ħ ^ 2 / (2 * m) * ψ_xx x + U x * ψ x = E * ψ x

end Phybook.schrodinger_time_independent
