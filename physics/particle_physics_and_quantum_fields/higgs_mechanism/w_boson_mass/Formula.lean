module

public import Mathlib

@[expose] public section

namespace Phybook.w_boson_mass

/-- W boson mass from the Higgs field: `m_W = g_w * v_h / (2 * c_0**2)`. `m_W`: W boson mass (kg);
`g_w`: weak SU(2) coupling strength; `v_h`: Higgs vacuum value, about 246 GeV, as an energy (J);
`c_0`: speed of light in empty space (m/s). -/
def formula (m_W g_w v_h c_0 : ℝ) : Prop :=
  m_W = g_w * v_h / (2 * c_0 ^ 2)

end Phybook.w_boson_mass
