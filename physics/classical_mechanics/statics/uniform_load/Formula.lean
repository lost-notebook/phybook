module

public import Mathlib

@[expose] public section

namespace Phybook.uniform_load

/-- Evenly spread load: `F = w * L; x_F = L / 2`. `F`: total load (N); `w`: load on each metre
(N/m); `L`: length of the load (m); `x_F`: distance from the start of the load to where the
total acts (m). -/
def formula (F w L x_F : ℝ) : Prop :=
  F = w * L ∧ x_F = L / 2

/-- Everything the result needs. -/
def assumptions (F w L x_F : ℝ) : Prop :=
  0 < w ∧ 0 < L ∧ F = (∫ _x in (0 : ℝ)..L, w) ∧ F * x_F = ∫ x in (0 : ℝ)..L, w * x

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (F w L x_F : ℝ),
    assumptions F w L x_F → formula F w L x_F

end Phybook.uniform_load
