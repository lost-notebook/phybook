module

public import Mathlib
public import physics.nuclear_physics.radioactivity.radioactive_decay.Formula

@[expose] public section

namespace Phybook.half_life

/-- Half-life: `t_h = log(2) / lam`. `t_h`: half-life (s); `lam`: decay constant (1/s). -/
def formula (t_h lam : ℝ) : Prop :=
  t_h = Real.log 2 / lam

/-- Everything the result needs. -/
def assumptions (t_h lam N_0 : ℝ) : Prop :=
  0 < lam ∧ 0 < N_0 ∧ Phybook.radioactive_decay.formula (N_0 / 2) N_0 lam t_h

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (t_h lam N_0 : ℝ),
    assumptions t_h lam N_0 → formula t_h lam

end Phybook.half_life
