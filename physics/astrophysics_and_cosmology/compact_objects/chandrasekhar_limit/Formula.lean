module

public import Mathlib

@[expose] public section

namespace Phybook.chandrasekhar_limit

/-- Chandrasekhar white-dwarf mass limit: `M_ch = k_ch * M_s`. `M_ch`: approximate mass limit (kg);
`k_ch`: numerical factor, about 1.4 for this model; `M_s`: mass of the Sun (kg). -/
def formula (M_ch k_ch M_s : ℝ) : Prop :=
  M_ch = k_ch * M_s

end Phybook.chandrasekhar_limit
