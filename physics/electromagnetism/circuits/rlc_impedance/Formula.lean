module

public import Mathlib

@[expose] public section

namespace Phybook.rlc_impedance

/-- AC impedance of a series RLC circuit: `Z = sqrt(R**2 + (omega * L - 1 / (omega * C))**2)`. `Z`:
size of the impedance (ohm); `R`: resistance (ohm); `omega`: angular frequency of the AC supply
(rad/s); `L`: inductance (H); `C`: capacitance (F). -/
def formula (Z R ω L C : ℝ) : Prop :=
  Z = Real.sqrt (R ^ 2 + (ω * L - 1 / (ω * C)) ^ 2)

/-- Everything the result needs. -/
def assumptions (Z R ω L C : ℝ) : Prop :=
  0 < R ∧ 0 < ω ∧ 0 < L ∧ 0 < C ∧
    Z = ‖(⟨R, ω * L - 1 / (ω * C)⟩ : ℂ)‖

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (Z R ω L C : ℝ),
    assumptions Z R ω L C → formula Z R ω L C

end Phybook.rlc_impedance
