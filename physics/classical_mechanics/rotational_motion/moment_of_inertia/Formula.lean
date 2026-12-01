module

public import Mathlib

@[expose] public section

namespace Phybook.moment_of_inertia

/-- The moment of inertia `I` (kg·m²) is the sum of each particle's mass `m j` (kg) times the square
of its distance `r j` (m) from the axis. -/
def formula {n : ℕ} (I : ℝ) (m r : Fin n → ℝ) : Prop :=
  I = ∑ j, m j * r j ^ 2

end Phybook.moment_of_inertia
