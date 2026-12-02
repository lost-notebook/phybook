module

public import Mathlib

@[expose] public section

namespace Phybook.brownian_rms_displacement

/-- Spread of a randomly moving particle: `x_rms = sqrt(2 * D * t)`. `x_rms`: typical (root-mean-
square) distance moved along one direction (m); `D`: diffusion coefficient (m^2/s); `t`: time
(s). -/
def formula (x_rms D t : ℝ) : Prop :=
  x_rms = Real.sqrt (2 * D * t)

end Phybook.brownian_rms_displacement
