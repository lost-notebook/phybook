module

public import Mathlib

@[expose] public section

namespace Phybook.lorentz_force

/-- The force `F` (N) on a charge `q` (C) with velocity `v` (m/s), in an electric field `E` (V/m)
and magnetic field `B` (T). All except `q` are 3D vectors. -/
def formula (F : Fin 3 → ℝ) (q : ℝ) (E v B : Fin 3 → ℝ) : Prop :=
  F = q • (E + crossProduct v B)

end Phybook.lorentz_force
