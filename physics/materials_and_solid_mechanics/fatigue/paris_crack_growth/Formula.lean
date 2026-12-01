module

public import Mathlib

@[expose] public section

namespace Phybook.paris_crack_growth

/-- Paris's law for crack growth: `da_dN = C_p * dK**m_p`. `da_dN`: crack growth per cycle (m);
`C_p`: measured constant; its units depend on m_p (varies); `dK`: change in stress intensity
during each cycle (Pa*m^0.5); `m_p`: measured exponent. -/
def formula (da_dN C_p ΔK m_p : ℝ) : Prop :=
  da_dN = C_p * ΔK ^ m_p

end Phybook.paris_crack_growth
