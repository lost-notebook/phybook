module

public import Mathlib

@[expose] public section

namespace Phybook.maxwell_equations

/-- Maxwell's equations (integral form): `Phi_Es = Q / eps_0; Phi_Bs = 0; circ_E = -dPhi_B; circ_B =
mu_0 * (I + eps_0 * dPhi_E)`. `Phi_Es`: electric flux out through a closed surface (V*m); `Q`:
total charge inside the closed surface (C); `eps_0`: permittivity of empty space (F/m);
`Phi_Bs`: magnetic flux out through the closed surface (Wb); `circ_E`: electric field added up
around a closed loop (V); `dPhi_B`: rate of change of magnetic flux through the loop (V);
`circ_B`: magnetic field added up around the loop (T*m); `mu_0`: permeability of empty space
(T*m/A); `I`: total current through the loop (A); `dPhi_E`: rate of change of electric flux
through the loop (V*m/s). -/
def formula (Φ_Es Q ε_0 Φ_Bs circ_E dΦ_B circ_B μ_0 I dΦ_E : ℝ) : Prop :=
  Φ_Es = Q / ε_0 ∧ Φ_Bs = 0 ∧ circ_E = -dΦ_B ∧ circ_B = μ_0 * (I + ε_0 * dΦ_E)

end Phybook.maxwell_equations
