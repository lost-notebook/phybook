module

public import Mathlib

@[expose] public section

namespace Phybook.qed_running_coupling

/-- Strength of electromagnetism at high energy: `alpha_q = alpha_0 * (1 + alpha_0 / (3 * pi) *
log(Q**2 / (m * c_0)**2))`. `alpha_q`: effective fine-structure constant at momentum transfer Q;
`alpha_0`: fine-structure constant at low energy; `Q`: size of the momentum transferred
(kg*m/s); `m`: mass of the electron (kg); `c_0`: speed of light in empty space (m/s). -/
def formula (α_q α_0 Q m c_0 : ℝ) : Prop :=
  α_q = α_0 * (1 + α_0 / (3 * Real.pi) * Real.log (Q ^ 2 / (m * c_0) ^ 2))

end Phybook.qed_running_coupling
