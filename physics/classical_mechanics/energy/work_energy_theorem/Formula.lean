module

public import Mathlib
public import physics.classical_mechanics.dynamics.newton_second_law.Formula
public import physics.classical_mechanics.motion.constant_acceleration_speed.Formula
public import physics.classical_mechanics.energy.work.Formula
public import physics.classical_mechanics.energy.kinetic_energy.Formula

@[expose] public section

namespace Phybook.work_energy_theorem

/-- Work–energy theorem: `W_net = K_f - K_i`. `W_net`: total work done by all forces (J); `K_f`:
final kinetic energy (J); `K_i`: starting kinetic energy (J). -/
def formula (W_net K_f K_i : ℝ) : Prop :=
  W_net = K_f - K_i

/-- Everything the result needs. -/
def assumptions (W_net K_f K_i F m a v_f v_i d : ℝ) : Prop :=
  0 < m ∧ Phybook.newton_second_law.formula F m a ∧
    Phybook.constant_acceleration_speed.formula v_f v_i a d 0 ∧
    Phybook.work.formula W_net F d 0 ∧
    Phybook.kinetic_energy.formula K_f m v_f ∧ Phybook.kinetic_energy.formula K_i m v_i

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (W_net K_f K_i F m a v_f v_i d : ℝ),
    assumptions W_net K_f K_i F m a v_f v_i d → formula W_net K_f K_i

end Phybook.work_energy_theorem
