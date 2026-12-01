---
tags: [rule, derived]
---

# Newton's law from a Lagrangian

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
m * a = -dU_dx
```

| Symbol | Meaning | Unit |
|---|---|---|
| `m` | mass | `kg` |
| `a` | acceleration | `m/s^2` |
| `dU_dx` | rate of change of potential energy with position | `N` |

- **Conditions:** `m > 0`
- **Assumes:** one particle moves in one direction; constant mass; potential energy depends only on position; L = kinetic energy − potential energy
- **Doesn't apply to:** friction without an extra term; systems with several coordinates
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A Lagrangian combines kinetic and potential energy: `L = mv²/2 − U(x)`. The **Euler–Lagrange equation** says `d/dt(∂L/∂v) = ∂L/∂x`. Lean uses calculus to get Newton's second law with the force `−dU/dx`.

## Worked example

For a spring, `U = kx²/2`, so `−dU/dx = −kx`, which gives `ma = −kx`.

## When it works

It's useful for systems with constraints. This proof covers one particle and a potential that depends only on position. Friction usually needs an extra term.

## Common mistakes

- Using total energy instead of kinetic **minus** potential energy.
- Leaving out friction without handling it separately.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Lagrangian and Hamiltonian mechanics](../lagrangian_and_hamiltonian_mechanics.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Related:** [Newton's second law](../../dynamics/newton_second_law/newton_second_law.md), [Work and potential energy](../../energy/conservative_work/conservative_work.md), [Momentum from space symmetry](../../../particle_physics_and_quantum_fields/symmetries/translation_symmetry/translation_symmetry.md)

## Sources

- <https://ocw.mit.edu/courses/16-07-dynamics-fall-2009/b39e882f1524a0f6a98553ee33ea6f35_MIT16_07F09_Lec20.pdf>: Lagrange's equations and the Lagrangian
<!-- END GENERATED: links -->
