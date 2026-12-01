---
tags: [rule, derived]
---

# Momentum from space symmetry

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
p_1 = p_2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `p_1` | canonical momentum at time 1 | `kg*m/s` |
| `p_2` | canonical momentum at time 2 | `kg*m/s` |

- **Assumes:** Lagrangian doesn't depend on position; Euler–Lagrange equation applies; one coordinate, for this proof
- **Doesn't apply to:** systems where position affects the Lagrangian
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

If the laws don't change when the whole system moves along one direction, canonical momentum in that direction is conserved. Canonical momentum isn't always `mv`. This is one example of **Noether's theorem**. Lean uses `dp/dt = ∂L/∂x` and `∂L/∂x = 0`, so momentum never changes. It doesn't prove the general theorem.

## Worked example

A free particle has no potential that depends on position, so its momentum doesn't change.

## When it works

Use the canonical momentum that matches the symmetry. Friction or another position-dependent force can remove the symmetry.

## Common mistakes

- Thinking every possible symmetry conserves ordinary momentum.
- Ignoring an outside force that breaks the symmetry.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Symmetries](../symmetries.md)
- **Also in:** [Classical mechanics](../../../classical_mechanics/classical_mechanics.md)
- **Fields:** [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md), [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Related:** [Newton's law from a Lagrangian](../../../classical_mechanics/lagrangian_and_hamiltonian_mechanics/lagrangian_particle/lagrangian_particle.md), [Conservation of momentum for two objects](../../../classical_mechanics/momentum/momentum_conservation/momentum_conservation.md)

## Sources

- <https://ocw.mit.edu/courses/8-09-classical-mechanics-iii-fall-2014/04c9b750af0e52b90121e2fe00edf434_MIT8_09F14_Chapter_1.pdf>: Symmetry, cyclic coordinates and conserved momentum
<!-- END GENERATED: links -->
