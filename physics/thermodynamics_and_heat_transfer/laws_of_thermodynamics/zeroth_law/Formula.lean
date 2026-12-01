module

public import Mathlib

@[expose] public section

namespace Phybook.zeroth_law

/-- If bodies `A` and `B` are each in thermal equilibrium with body `C`, they are in thermal
equilibrium with each other. -/
def formula {Body : Type} (Equilibrium : Body → Body → Prop) : Prop :=
  ∀ A B C : Body, Equilibrium A C → Equilibrium B C → Equilibrium A B

end Phybook.zeroth_law
