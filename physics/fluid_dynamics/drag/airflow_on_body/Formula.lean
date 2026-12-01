module

public import Mathlib

@[expose] public section

namespace Phybook.airflow_on_body

/-- Rotor airflow on the body: `F_b = C_b * rho * A_s * v_b**2 / 2`. `F_b`: downward force on the
body (N); `C_b`: measured vertical drag coefficient of the body; `rho`: air density (kg/m^3);
`A_s`: body area in the airflow, seen from above (m^2); `v_b`: speed of the rotor's airflow at
the body (m/s). -/
def formula (F_b C_b ρ A_s v_b : ℝ) : Prop :=
  F_b = C_b * ρ * A_s * v_b ^ 2 / 2

end Phybook.airflow_on_body
