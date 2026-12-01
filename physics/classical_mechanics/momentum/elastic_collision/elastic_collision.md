---
tags: [rule, derived]
---

# Elastic collision along a line

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
u_1 = ((m_1 - m_2) * v_1 + 2 * m_2 * v_2) / (m_1 + m_2)
u_2 = ((m_2 - m_1) * v_2 + 2 * m_1 * v_1) / (m_1 + m_2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `u_1` | velocity of object 1 after | `m/s` |
| `u_2` | velocity of object 2 after | `m/s` |
| `m_1` | mass of object 1 | `kg` |
| `m_2` | mass of object 2 | `kg` |
| `v_1` | velocity of object 1 before | `m/s` |
| `v_2` | velocity of object 2 before | `m/s` |

- **Conditions:** `m_1 > 0`; `m_2 > 0`
- **Assumes:** motion along one line; momentum and kinetic energy are both conserved; the collision changes the velocity of object 1
- **Doesn't apply to:** collisions that lose kinetic energy; collisions that aren't along one line
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In an elastic collision, both momentum and total kinetic energy are conserved. In a head-on collision between objects with equal masses, they swap velocities.

## Worked example

A 1.0 kg cart moving at 3.0 m/s has an elastic collision with a still 1.0 kg cart (made-up values). The first cart stops, and the second moves off at 3.0 m/s.

## When it works

Use it for head-on elastic collisions. Real collisions lose some kinetic energy, so this is an ideal model. Collisions in two dimensions need more information.

## Common mistakes

- Using it when objects stick together or lose a lot of kinetic energy.
- Ignoring the direction of each velocity.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Momentum](../momentum.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Builds on:** [Momentum](../linear_momentum/linear_momentum.md), [Conservation of momentum for two objects](../momentum_conservation/momentum_conservation.md), [Kinetic energy](../../energy/kinetic_energy/kinetic_energy.md)
- **Related:** [Coefficient of restitution](../coefficient_of_restitution/coefficient_of_restitution.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/9-4-types-of-collisions>: Elastic collisions, where kinetic energy is also conserved
<!-- END GENERATED: links -->
