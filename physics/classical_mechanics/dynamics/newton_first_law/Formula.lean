module

public import Mathlib

@[expose] public section

namespace Phybook.newton_first_law

/-- If the net outside force `F_net` (N) is zero at all times, the velocity `v` (m/s) never changes. -/
def formula (F_net v : ℝ → ℝ) : Prop :=
  (∀ t : ℝ, F_net t = 0) → ∀ t₁ t₂ : ℝ, v t₁ = v t₂

end Phybook.newton_first_law
