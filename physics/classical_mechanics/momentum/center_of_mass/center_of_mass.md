---
tags: [rule, definition]
---

# Centre of mass of two objects

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
x_cm = (m_1 * x_1 + m_2 * x_2) / (m_1 + m_2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `x_cm` | position of the centre of mass | `m` |
| `m_1` | mass of object 1 | `kg` |
| `x_1` | position of object 1 | `m` |
| `m_2` | mass of object 2 | `kg` |
| `x_2` | position of object 2 | `m` |

- **Conditions:** `m_1 > 0`; `m_2 > 0`
- **Assumes:** each position is that object's own centre of mass
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The centre of mass is the average position of the mass. It's closer to the heavier object.

## Worked example

A 1.0 kg object is at 0 m and a 3.0 kg object is at 4.0 m (made-up values). Their centre of mass is at `12 / 4.0 = 3.0 m`.

## When it works

Use it for two objects along one direction. Work out other directions separately. For more objects, add each one's mass times its position, then divide by the total mass.

## Common mistakes

- Finding the midpoint without using the masses.
- Measuring the positions from different points.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Momentum](../momentum.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md), [Statics](../../../../fields/field_statics.md)
- **Used to derive:** [Centre of gravity](../../statics/center_of_gravity/center_of_gravity.md)
- **Related:** [Parallel-axis theorem](../../rotational_motion/parallel_axis_theorem/parallel_axis_theorem.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/9-6-center-of-mass>: Centre of mass as an average position weighted by mass
<!-- END GENERATED: links -->
