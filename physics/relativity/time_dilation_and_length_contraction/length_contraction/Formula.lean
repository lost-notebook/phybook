module

public import Mathlib
public import physics.relativity.time_dilation_and_length_contraction.time_dilation.Formula

@[expose] public section

namespace Phybook.length_contraction

/-- Length contraction: `L = L_0 / gam`. `L`: length along the motion, measured in the other frame
(m); `L_0`: length in the object's own frame (proper length) (m); `gam`: Lorentz factor. -/
def formula (L L_0 γ : ℝ) : Prop :=
  L = L_0 / γ

/-- Everything the result needs. -/
def assumptions (L L_0 γ v Δt Δτ : ℝ) : Prop :=
  0 < γ ∧ 0 < v ∧ Phybook.time_dilation.formula Δt γ Δτ ∧ L_0 = v * Δt ∧ L = v * Δτ

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (L L_0 γ v Δt Δτ : ℝ),
    assumptions L L_0 γ v Δt Δτ → formula L L_0 γ

end Phybook.length_contraction
