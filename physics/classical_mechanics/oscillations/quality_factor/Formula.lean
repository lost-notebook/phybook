module

public import Mathlib

@[expose] public section

namespace Phybook.quality_factor

/-- Quality factor: `Q = m * omega_0 / b`. `Q`: quality factor; `m`: mass (kg); `omega_0`: angular
frequency without damping (rad/s); `b`: damping coefficient (kg/s). -/
def formula (Q m ω_0 b : ℝ) : Prop :=
  Q = m * ω_0 / b

end Phybook.quality_factor
