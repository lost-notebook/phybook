---
tags: [rule, definition]
---

# Momentum

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
p = m * v
```

| Symbol | Meaning | Unit |
|---|---|---|
| `p` | momentum along one direction | `kg*m/s` |
| `m` | mass | `kg` |
| `v` | velocity along the same direction | `m/s` |

- **Conditions:** `m > 0`
- **Assumes:** speeds much lower than the speed of light
- **Doesn't apply to:** speeds close to the speed of light
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Momentum is mass times velocity, so it has a direction. A heavy, slow object can have the same momentum as a light, fast one.

## Worked example

A 2.0 kg ball moves at 3.0 m/s (made-up values). Its momentum is `2.0 × 3.0 = 6.0 kg·m/s` in the direction of motion.

## When it works

Use it at everyday speeds. In two or three dimensions, work out each direction separately.

## Common mistakes

- Ignoring direction.
- Mixing up momentum and kinetic energy. Doubling the speed doubles momentum, but gives four times the kinetic energy.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Momentum](../momentum.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Used to derive:** [Elastic collision along a line](../elastic_collision/elastic_collision.md), [Impulse–momentum theorem](../impulse_momentum_theorem/impulse_momentum_theorem.md), [Collision where objects stick together](../inelastic_collision/inelastic_collision.md)
- **Related:** [Kinetic energy](../../energy/kinetic_energy/kinetic_energy.md), [Angular momentum](../../rotational_motion/angular_momentum/angular_momentum.md), [Relativistic momentum](../../../relativity/relativistic_energy_and_momentum/relativistic_momentum/relativistic_momentum.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/9-1-linear-momentum>: Momentum as mass times velocity
<!-- END GENERATED: links -->
