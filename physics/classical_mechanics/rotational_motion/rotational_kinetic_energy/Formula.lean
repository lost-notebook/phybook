module

public import Mathlib
public import physics.classical_mechanics.energy.kinetic_energy.Formula
public import physics.classical_mechanics.rotational_motion.tangential_speed.Formula
public import physics.classical_mechanics.rotational_motion.moment_of_inertia.Formula

@[expose] public section

namespace Phybook.rotational_kinetic_energy

/-- Rotational kinetic energy: `K = I * omega**2 / 2`. `K`: rotational kinetic energy (J); `I`:
moment of inertia about the axis (kg*m^2); `omega`: angular speed (rad/s). -/
def formula (K I ω : ℝ) : Prop :=
  K = I * ω ^ 2 / 2

/-- Everything the result needs. -/
def assumptions (K I ω : ℝ) (n : ℕ) (m r v k : Fin n → ℝ) : Prop :=
  K = ∑ j, k j ∧ (∀ j, Phybook.kinetic_energy.formula (k j) (m j) (v j)) ∧
    (∀ j, Phybook.tangential_speed.formula (v j) (r j) ω) ∧
    Phybook.moment_of_inertia.formula I m r

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (K I ω : ℝ) (n : ℕ) (m r v k : Fin n → ℝ),
    assumptions K I ω n m r v k → formula K I ω

end Phybook.rotational_kinetic_energy
