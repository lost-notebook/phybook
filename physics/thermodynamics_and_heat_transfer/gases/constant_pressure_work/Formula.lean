module

public import Mathlib
public import physics.fluid_dynamics.pressure.fluid_pressure.Formula
public import physics.classical_mechanics.energy.work.Formula

@[expose] public section

namespace Phybook.constant_pressure_work

/-- Work by a gas at constant pressure: `W = p * dV`. `W`: work done by the gas (J); `p`: constant
pressure on the piston (Pa); `dV`: increase in volume (m^3). -/
def formula (W p ΔV : ℝ) : Prop :=
  W = p * ΔV

/-- Everything the result needs. -/
def assumptions (W p ΔV F A d : ℝ) : Prop :=
  0 < A ∧ 0 < p ∧ 0 ≤ d ∧ ΔV = A * d ∧ Phybook.fluid_pressure.formula p F A ∧
    Phybook.work.formula W F d 0

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (W p ΔV F A d : ℝ),
    assumptions W p ΔV F A d → formula W p ΔV

end Phybook.constant_pressure_work
