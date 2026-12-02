module

public import Mathlib

@[expose] public section

namespace Phybook.osmotic_pressure

/-- Osmotic pressure of a dilute solution: `P_os = c * R * T`. `P_os`: osmotic pressure (Pa); `c`:
concentration of dissolved particles (mol/m^3); `R`: molar gas constant (J/(mol*K)); `T`:
absolute temperature (K). -/
def formula (P_os c R T : ℝ) : Prop :=
  P_os = c * R * T

end Phybook.osmotic_pressure
