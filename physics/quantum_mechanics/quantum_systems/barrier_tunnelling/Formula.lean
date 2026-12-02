module

public import Mathlib

@[expose] public section

namespace Phybook.barrier_tunnelling

/-- Tunnelling through a wide, high barrier: `T = 16 * (E / U_0) * (1 - E / U_0) * exp(-2 * beta *
L); beta = sqrt(2 * m * (U_0 - E)) / hbar`. `T`: chance that the particle gets through; `E`:
energy of the particle (J); `U_0`: height of the barrier (J); `beta`: how fast the wave dies
away inside the barrier (1/m); `L`: width of the barrier (m); `m`: mass of the particle (kg);
`hbar`: reduced Planck constant (J*s). -/
def formula (T E U_0 β L m ħ : ℝ) : Prop :=
  T = 16 * (E / U_0) * (1 - E / U_0) * Real.exp (-2 * β * L) ∧
    β = Real.sqrt (2 * m * (U_0 - E)) / ħ

end Phybook.barrier_tunnelling
