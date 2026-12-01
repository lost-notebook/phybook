---
tags: [rule, definition]
---

# Average acceleration

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
a_avg = dv / dt
```

| Symbol | Meaning | Unit |
|---|---|---|
| `a_avg` | average acceleration | `m/s^2` |
| `dv` | change in velocity | `m/s` |
| `dt` | time taken | `s` |

- **Conditions:** `dt > 0`
- **Assumes:** motion along one direction
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Average acceleration is how much velocity changes, divided by the time taken. A negative value doesn't always mean slowing down, because it depends on the direction of motion.

## Worked example

A car goes from 10 m/s to 25 m/s in 5.0 s (made-up values). Its average acceleration is `15 / 5.0 = 3.0 m/s²`.

## When it works

Use it over any time interval longer than zero, with velocity measured along one direction.

## Common mistakes

- Assuming negative acceleration always means slowing down.
- Using the change in speed when the direction also changes.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Motion](../motion.md)
- **Fields:** [Kinematics](../../../../fields/field_kinematics.md)
- **Used to derive:** [Impulse–momentum theorem](../../momentum/impulse_momentum_theorem/impulse_momentum_theorem.md)
- **Related:** [Average velocity](../average_velocity/average_velocity.md), [Instantaneous acceleration](../instantaneous_acceleration/instantaneous_acceleration.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/3-3-average-and-instantaneous-acceleration>: Average acceleration as the change in velocity divided by time
<!-- END GENERATED: links -->
