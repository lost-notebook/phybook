---
tags: [rule, derived]
---

# Collision where objects stick together

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v_f = (m_1 * v_1 + m_2 * v_2) / (m_1 + m_2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_f` | shared velocity after the collision | `m/s` |
| `m_1` | mass of object 1 | `kg` |
| `v_1` | velocity of object 1 before | `m/s` |
| `m_2` | mass of object 2 | `kg` |
| `v_2` | velocity of object 2 before | `m/s` |

- **Conditions:** `m_1 > 0`; `m_2 > 0`
- **Assumes:** motion along one line; objects stick together; momentum is conserved
- **Doesn't apply to:** objects that bounce apart
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

When two objects collide and stick together, they share one final velocity. Momentum is conserved. If they were moving at different velocities before, some kinetic energy becomes heat, sound or damage.

## Worked example

A 2.0 kg cart moving at 3.0 m/s sticks to a still 1.0 kg cart (made-up values). They move together at `6.0 / 3.0 = 2.0 m/s`.

## When it works

Use it for a collision along one line when outside forces have almost no effect. Use negative velocities for motion the other way.

## Common mistakes

- Using conservation of kinetic energy.
- Ignoring the direction of either velocity.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Momentum](../momentum.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Builds on:** [Momentum](../linear_momentum/linear_momentum.md), [Conservation of momentum for two objects](../momentum_conservation/momentum_conservation.md)
- **Related:** [Coefficient of restitution](../coefficient_of_restitution/coefficient_of_restitution.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/9-4-types-of-collisions>: Perfectly inelastic collisions, where objects stick together
<!-- END GENERATED: links -->
