module

public import Mathlib

@[expose] public section

namespace Phybook.image_magnification

/-- Image magnification: `M = -d_i / d_o`. `M`: magnification; `d_i`: image distance, with its sign
(m); `d_o`: object distance (m). -/
def formula (M d_i d_o : ℝ) : Prop :=
  M = -d_i / d_o

end Phybook.image_magnification
