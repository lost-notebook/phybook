module

public import Mathlib

@[expose] public section

namespace Phybook.engine_efficiency

/-- Heat engine efficiency: `e = W / Q_h`. `e`: efficiency, where 1 is 100%; `W`: work done by the
engine in one cycle (J); `Q_h`: heat taken from the hot source in one cycle (J). -/
def formula (e W Q_h : ℝ) : Prop :=
  e = W / Q_h

end Phybook.engine_efficiency
