module

public import Mathlib

@[expose] public section

namespace Phybook.surface_tension

/-- Surface tension: `gamma = F / L`. `gamma`: surface tension (N/m); `F`: force from the stretched
liquid surface (N); `L`: length of the edge the force acts along (m). -/
def formula (γ F L : ℝ) : Prop :=
  γ = F / L

end Phybook.surface_tension
